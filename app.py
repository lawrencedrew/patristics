"""
Orthodox Patristics: A Comprehensive Course
Interactive Streamlit GUI for course navigation, progress tracking, and database exploration.
"""

import sqlite3
import os
import random
from datetime import datetime
from pathlib import Path

import streamlit as st

# ---------------------------------------------------------------------------
# Constants
# ---------------------------------------------------------------------------

DB_PATH = os.path.join(os.path.dirname(__file__), "data", "patristics.db")
MODULES_DIR = os.path.join(os.path.dirname(__file__), "course", "modules")
TOTAL_MODULES = 36

COURSE_STRUCTURE = {
    "Part I: Foundations": {
        "range": (1, 6),
        "modules": {
            1: "Prolegomena -- What is Patristics?",
            2: "The Apostolic Fathers and the Shape of Early Christianity",
            3: "The Apologists and the Encounter with Hellenism",
            4: "Irenaeus and the Battle Against Gnosticism",
            5: "Alexandria and Antioch -- Two Schools of Theology",
            6: "Greek Patristic Language -- Reading Workshop",
        },
    },
    "Part II: The Trinitarian Crisis": {
        "range": (7, 12),
        "modules": {
            7: "The Arian Crisis and the Council of Nicaea (325)",
            8: "The Cappadocian Settlement -- One Ousia, Three Hypostaseis",
            9: "The Filioque Controversy",
            10: "The Desert Fathers and the Birth of Monasticism",
            11: "Liturgy and Sacramental Theology in the Fathers",
            12: "Scripture and the Fathers -- Orthodox Biblical Hermeneutics",
        },
    },
    "Part III: Christological Controversies": {
        "range": (13, 18),
        "modules": {
            13: "The Nestorian Controversy and the Council of Ephesus (431)",
            14: "Chalcedon and Its Aftermath",
            15: "Maximus the Confessor -- The Synthesis",
            16: "Dyothelitism and Constantinople III (681)",
            17: "The Iconoclast Controversy and Nicaea II (787)",
            18: "The Oriental Orthodox -- Dialogue and Reconciliation",
        },
    },
    "Part IV: Byzantine Synthesis and Hesychasm": {
        "range": (19, 24),
        "modules": {
            19: "Pseudo-Dionysius the Areopagite",
            20: "Byzantine Monasticism and Spirituality",
            21: "Gregory Palamas and the Hesychast Controversy",
            22: "Ecclesiology -- The Church in the Fathers",
            23: "Eschatology in the Fathers",
            24: "Mariology in the Fathers",
        },
    },
    "Part V: Modern Orthodox Theology": {
        "range": (25, 30),
        "modules": {
            25: "The Philokalia and the Hesychast Revival",
            26: "The Russian Religious Renaissance",
            27: "The Neo-Patristic Synthesis -- Florovsky and Lossky",
            28: "Contemporary Orthodox Theology I -- Systematic Voices",
            29: "Contemporary Orthodox Theology II -- The Next Generation",
            30: "Patristics and Ecumenism",
        },
    },
    "Part VI: Synthesis and Research": {
        "range": (31, 36),
        "modules": {
            31: "Patristic Anthropology -- The Human Person",
            32: "Patristic Cosmology -- Creation and the Natural World",
            33: "Soteriology -- Models of Salvation in the Fathers",
            34: "Comparative Patristics -- East and West",
            35: "Independent Research Project",
            36: "Comprehensive Examination and Integration",
        },
    },
}

PATRISTIC_QUOTES = [
    (
        "The glory of God is a living man; and the life of man consists in beholding God.",
        "St. Irenaeus of Lyons, Against Heresies IV.20.7",
    ),
    (
        "He became what we are, that He might make us what He is.",
        "St. Athanasius the Great, On the Incarnation 54",
    ),
    (
        "God became man so that man might become god.",
        "St. Athanasius the Great",
    ),
    (
        "Acquire the Spirit of Peace, and thousands around you will be saved.",
        "St. Seraphim of Sarov",
    ),
    (
        "Theology without action is the theology of demons.",
        "St. Maximus the Confessor",
    ),
    (
        "If you are a theologian, you will pray truly. And if you pray truly, you are a theologian.",
        "Evagrius Ponticus, On Prayer 61",
    ),
    (
        "The one who has tasted the truth is not contentious for words.",
        "St. Ephrem the Syrian",
    ),
    (
        "We knew not whether we were in heaven or on earth.",
        "Envoys of Prince Vladimir, on the Divine Liturgy in Constantinople",
    ),
    (
        "Man is the creature that has received the command to become god.",
        "St. Basil the Great",
    ),
    (
        "The descent into hell is easy; the ascent -- that is the task, that is the labour.",
        "St. John Climacus, The Ladder of Divine Ascent",
    ),
    (
        "Do not say that you have a pure heart if there is no guard at your lips.",
        "Abba Poemen, Sayings of the Desert Fathers",
    ),
    (
        "Stand at the door of your heart and let no thought enter without interrogating it.",
        "St. Hesychios the Priest",
    ),
]

# ---------------------------------------------------------------------------
# Database helpers
# ---------------------------------------------------------------------------


def get_db() -> sqlite3.Connection:
    """Return a connection to the SQLite database, creating progress tables if needed."""
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA journal_mode=WAL;")
    conn.execute(
        """
        CREATE TABLE IF NOT EXISTS course_progress (
            module_id INTEGER PRIMARY KEY,
            status TEXT CHECK(status IN ('not_started', 'in_progress', 'completed'))
                DEFAULT 'not_started',
            started_at TIMESTAMP,
            completed_at TIMESTAMP,
            notes TEXT,
            essay_draft TEXT
        );
        """
    )
    conn.execute(
        """
        CREATE TABLE IF NOT EXISTS reading_checklist (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            module_id INTEGER,
            reading_item TEXT,
            is_completed BOOLEAN DEFAULT 0,
            completed_at TIMESTAMP
        );
        """
    )
    conn.commit()
    return conn


def get_module_progress(conn: sqlite3.Connection, module_id: int) -> dict:
    row = conn.execute(
        "SELECT * FROM course_progress WHERE module_id = ?", (module_id,)
    ).fetchone()
    if row:
        return dict(row)
    return {
        "module_id": module_id,
        "status": "not_started",
        "started_at": None,
        "completed_at": None,
        "notes": "",
        "essay_draft": "",
    }


def upsert_progress(conn: sqlite3.Connection, module_id: int, **fields):
    existing = conn.execute(
        "SELECT module_id FROM course_progress WHERE module_id = ?", (module_id,)
    ).fetchone()
    if existing:
        sets = ", ".join(f"{k} = ?" for k in fields)
        vals = list(fields.values()) + [module_id]
        conn.execute(
            f"UPDATE course_progress SET {sets} WHERE module_id = ?", vals
        )
    else:
        fields["module_id"] = module_id
        cols = ", ".join(fields.keys())
        placeholders = ", ".join("?" for _ in fields)
        conn.execute(
            f"INSERT INTO course_progress ({cols}) VALUES ({placeholders})",
            list(fields.values()),
        )
    conn.commit()


def get_all_progress(conn: sqlite3.Connection) -> dict[int, dict]:
    rows = conn.execute("SELECT * FROM course_progress").fetchall()
    return {r["module_id"]: dict(r) for r in rows}


def get_completion_counts(conn: sqlite3.Connection) -> tuple[int, int, int]:
    """Return (completed, in_progress, not_started) counts."""
    rows = conn.execute(
        "SELECT status, COUNT(*) as cnt FROM course_progress GROUP BY status"
    ).fetchall()
    counts = {r["status"]: r["cnt"] for r in rows}
    completed = counts.get("completed", 0)
    in_progress = counts.get("in_progress", 0)
    not_started = TOTAL_MODULES - completed - in_progress
    return completed, in_progress, not_started


def get_reading_items(conn: sqlite3.Connection, module_id: int) -> list[dict]:
    rows = conn.execute(
        "SELECT * FROM reading_checklist WHERE module_id = ? ORDER BY id",
        (module_id,),
    ).fetchall()
    return [dict(r) for r in rows]


def ensure_reading_item(conn: sqlite3.Connection, module_id: int, item: str) -> int:
    row = conn.execute(
        "SELECT id FROM reading_checklist WHERE module_id = ? AND reading_item = ?",
        (module_id, item),
    ).fetchone()
    if row:
        return row["id"]
    cur = conn.execute(
        "INSERT INTO reading_checklist (module_id, reading_item) VALUES (?, ?)",
        (module_id, item),
    )
    conn.commit()
    return cur.lastrowid


def update_reading_item(conn: sqlite3.Connection, item_id: int, completed: bool):
    ts = datetime.now().isoformat() if completed else None
    conn.execute(
        "UPDATE reading_checklist SET is_completed = ?, completed_at = ? WHERE id = ?",
        (int(completed), ts, item_id),
    )
    conn.commit()


# ---------------------------------------------------------------------------
# Module content helpers
# ---------------------------------------------------------------------------


def module_md_path(module_id: int) -> str:
    return os.path.join(MODULES_DIR, f"module_{module_id:02d}.md")


def load_module_content(module_id: int) -> str | None:
    p = module_md_path(module_id)
    if os.path.exists(p):
        return Path(p).read_text(encoding="utf-8")
    return None


def get_module_title(module_id: int) -> str:
    for part_info in COURSE_STRUCTURE.values():
        if module_id in part_info["modules"]:
            return part_info["modules"][module_id]
    return f"Module {module_id}"


def extract_readings_from_md(content: str) -> list[str]:
    """Extract reading items from markdown content (lines starting with '- ')
    under headings that contain keywords like 'reading', 'source', 'primary', 'secondary'."""
    readings = []
    in_reading_section = False
    reading_keywords = {
        "reading", "source", "primary", "secondary", "core reading",
        "supplementary", "materials", "key works",
    }
    for line in content.split("\n"):
        stripped = line.strip()
        if stripped.startswith("#"):
            heading_text = stripped.lstrip("#").strip().lower()
            in_reading_section = any(kw in heading_text for kw in reading_keywords)
        elif in_reading_section and stripped.startswith("- "):
            item = stripped[2:].strip()
            if item:
                readings.append(item)
    return readings


def extract_readings_from_outline(module_id: int) -> list[str]:
    """Fallback: extract readings from the course outline for a given module."""
    outline_path = os.path.join(os.path.dirname(__file__), "course", "COURSE_OUTLINE.md")
    if not os.path.exists(outline_path):
        return []
    content = Path(outline_path).read_text(encoding="utf-8")
    lines = content.split("\n")
    readings = []
    in_module = False
    in_reading_section = False
    reading_keywords = {
        "reading", "source", "primary", "secondary", "core reading",
        "supplementary", "materials", "key works",
    }
    module_header = f"Module {module_id}:"
    for line in lines:
        stripped = line.strip()
        if stripped.startswith("###") and module_header in stripped:
            in_module = True
            in_reading_section = False
            continue
        if in_module and stripped.startswith("###"):
            break  # next module
        if in_module and stripped.startswith("---"):
            break
        if in_module:
            if stripped.startswith("**") and stripped.endswith("**"):
                heading = stripped.strip("*").lower()
                in_reading_section = any(kw in heading for kw in reading_keywords)
            elif stripped.startswith("**") and ":" in stripped:
                heading = stripped.split(":", 1)[0].strip("*").lower()
                in_reading_section = any(kw in heading for kw in reading_keywords)
            elif in_reading_section and stripped.startswith("- "):
                item = stripped[2:].strip()
                if item:
                    readings.append(item)
            elif stripped == "" and in_reading_section:
                pass  # blank line within section
            elif not stripped.startswith("- ") and not stripped == "":
                in_reading_section = False
    return readings


# ---------------------------------------------------------------------------
# Streamlit app configuration
# ---------------------------------------------------------------------------

st.set_page_config(
    page_title="Orthodox Patristics: A Comprehensive Course",
    page_icon="\u2626",
    layout="wide",
    initial_sidebar_state="expanded",
)

# ---------------------------------------------------------------------------
# Custom CSS
# ---------------------------------------------------------------------------

st.markdown(
    """
    <style>
    /* Dark scholarly theme adjustments */
    .main .block-container {
        max-width: 1100px;
        padding-top: 2rem;
    }
    .stMarkdown h1, .stMarkdown h2, .stMarkdown h3 {
        font-family: 'Georgia', 'Times New Roman', serif;
    }
    div[data-testid="stSidebar"] {
        min-width: 320px;
    }
    div[data-testid="stSidebar"] .stMarkdown h1 {
        font-size: 1.2rem;
    }
    /* Card styling for database explorer */
    .db-card {
        border: 1px solid #444;
        border-radius: 8px;
        padding: 1rem 1.2rem;
        margin-bottom: 0.8rem;
        background: rgba(255,255,255,0.03);
    }
    .db-card h4 {
        margin-top: 0;
        color: #d4af37;
    }
    .db-card p {
        margin-bottom: 0.3rem;
    }
    .quote-box {
        border-left: 3px solid #d4af37;
        padding: 1rem 1.5rem;
        margin: 1.5rem 0;
        font-style: italic;
        background: rgba(212,175,55,0.05);
    }
    .quote-attribution {
        text-align: right;
        font-size: 0.9rem;
        color: #999;
        margin-top: 0.5rem;
    }
    .status-badge {
        display: inline-block;
        padding: 2px 10px;
        border-radius: 12px;
        font-size: 0.8rem;
        font-weight: 600;
    }
    .status-completed { background: #1b5e20; color: #a5d6a7; }
    .status-in-progress { background: #e65100; color: #ffcc80; }
    .status-not-started { background: #333; color: #888; }
    </style>
    """,
    unsafe_allow_html=True,
)

# ---------------------------------------------------------------------------
# Session state defaults
# ---------------------------------------------------------------------------

if "page" not in st.session_state:
    st.session_state.page = "home"
if "current_module" not in st.session_state:
    st.session_state.current_module = 1


def navigate(page: str, module_id: int | None = None):
    st.session_state.page = page
    if module_id is not None:
        st.session_state.current_module = module_id


# ---------------------------------------------------------------------------
# Sidebar
# ---------------------------------------------------------------------------

conn = get_db()
all_progress = get_all_progress(conn)


def status_icon(module_id: int) -> str:
    info = all_progress.get(module_id, {})
    s = info.get("status", "not_started")
    if s == "completed":
        return "\u2705"
    elif s == "in_progress":
        return "\U0001f4d6"
    return "\u25cb"


with st.sidebar:
    st.markdown("# \u2626 Patristics Course")

    if st.button("Home / Dashboard", use_container_width=True):
        navigate("home")

    if st.button("Database Explorer", use_container_width=True):
        navigate("db_explorer")

    st.divider()

    completed, in_progress, not_started = get_completion_counts(conn)
    st.progress(completed / TOTAL_MODULES)
    st.caption(f"{completed}/{TOTAL_MODULES} completed")

    st.divider()

    for part_name, part_info in COURSE_STRUCTURE.items():
        with st.expander(part_name, expanded=False):
            for mid, title in part_info["modules"].items():
                icon = status_icon(mid)
                label = f"{icon}  {mid}. {title}"
                if st.button(
                    label,
                    key=f"nav_{mid}",
                    use_container_width=True,
                ):
                    navigate("module", mid)

# ---------------------------------------------------------------------------
# Page: Home / Dashboard
# ---------------------------------------------------------------------------

if st.session_state.page == "home":
    st.title("\u2626 Orthodox Patristics: A Comprehensive Course")
    st.caption(
        "A self-directed programme for PhD-level competence in Orthodox patristic theology"
    )

    # Quote
    quote_text, quote_attr = random.choice(PATRISTIC_QUOTES)
    st.markdown(
        f"""<div class="quote-box">
        "{quote_text}"
        <div class="quote-attribution">-- {quote_attr}</div>
        </div>""",
        unsafe_allow_html=True,
    )

    # Progress overview
    st.subheader("Progress Overview")
    col1, col2, col3 = st.columns(3)
    col1.metric("Completed", f"{completed}/{TOTAL_MODULES}")
    col2.metric("In Progress", str(in_progress))
    col3.metric("Not Started", str(not_started))

    st.progress(completed / TOTAL_MODULES)

    # Current / next module
    st.subheader("Continue Studying")
    # Find first in-progress, or first not-started
    next_module = None
    for mid in range(1, TOTAL_MODULES + 1):
        info = all_progress.get(mid, {})
        if info.get("status") == "in_progress":
            next_module = mid
            break
    if next_module is None:
        for mid in range(1, TOTAL_MODULES + 1):
            info = all_progress.get(mid, {})
            if info.get("status", "not_started") == "not_started":
                next_module = mid
                break

    if next_module:
        info = all_progress.get(next_module, {})
        s = info.get("status", "not_started")
        status_label = "In Progress" if s == "in_progress" else "Not Yet Started"
        st.info(
            f"**Module {next_module}: {get_module_title(next_module)}**  \n"
            f"Status: {status_label}"
        )
        if st.button(
            f"Open Module {next_module}",
            key="home_open_module",
        ):
            navigate("module", next_module)
    else:
        st.success("All modules completed. Glory to God!")

    # Timeline of activity
    st.subheader("Activity Timeline")
    timeline_rows = conn.execute(
        """
        SELECT module_id, status, started_at, completed_at
        FROM course_progress
        WHERE started_at IS NOT NULL OR completed_at IS NOT NULL
        ORDER BY COALESCE(completed_at, started_at) DESC
        LIMIT 20
        """
    ).fetchall()

    if timeline_rows:
        for row in timeline_rows:
            r = dict(row)
            mid = r["module_id"]
            title = get_module_title(mid)
            if r["status"] == "completed" and r["completed_at"]:
                st.markdown(
                    f"\u2705 **Module {mid}** -- {title}  \n"
                    f"Completed: {r['completed_at']}"
                )
            elif r["started_at"]:
                st.markdown(
                    f"\U0001f4d6 **Module {mid}** -- {title}  \n"
                    f"Started: {r['started_at']}"
                )
    else:
        st.caption("No activity yet. Open a module to begin.")

    # Part-by-part breakdown
    st.subheader("Progress by Part")
    for part_name, part_info in COURSE_STRUCTURE.items():
        mods = part_info["modules"]
        part_completed = sum(
            1
            for mid in mods
            if all_progress.get(mid, {}).get("status") == "completed"
        )
        total = len(mods)
        pct = part_completed / total if total else 0
        st.markdown(f"**{part_name}** -- {part_completed}/{total}")
        st.progress(pct)


# ---------------------------------------------------------------------------
# Page: Module view
# ---------------------------------------------------------------------------

elif st.session_state.page == "module":
    mid = st.session_state.current_module
    title = get_module_title(mid)
    progress = get_module_progress(conn, mid)

    # Navigation arrows
    nav_col1, nav_col2, nav_col3 = st.columns([1, 6, 1])
    with nav_col1:
        if mid > 1 and st.button("\u2190 Prev"):
            navigate("module", mid - 1)
            st.rerun()
    with nav_col3:
        if mid < TOTAL_MODULES and st.button("Next \u2192"):
            navigate("module", mid + 1)
            st.rerun()

    st.title(f"Module {mid}: {title}")

    # Status display and buttons
    current_status = progress["status"]
    status_map = {
        "not_started": ("Not Started", "status-not-started"),
        "in_progress": ("In Progress", "status-in-progress"),
        "completed": ("Completed", "status-completed"),
    }
    label, css_class = status_map[current_status]
    st.markdown(
        f'<span class="status-badge {css_class}">{label}</span>',
        unsafe_allow_html=True,
    )

    btn_col1, btn_col2, btn_col3 = st.columns(3)
    with btn_col1:
        if current_status != "in_progress":
            if st.button("Mark as In Progress", use_container_width=True):
                upsert_progress(
                    conn,
                    mid,
                    status="in_progress",
                    started_at=datetime.now().isoformat(),
                )
                st.rerun()
    with btn_col2:
        if current_status != "completed":
            if st.button("Mark as Complete", use_container_width=True):
                upsert_progress(
                    conn,
                    mid,
                    status="completed",
                    completed_at=datetime.now().isoformat(),
                )
                st.rerun()
    with btn_col3:
        if current_status != "not_started":
            if st.button("Reset Status", use_container_width=True):
                upsert_progress(
                    conn,
                    mid,
                    status="not_started",
                    started_at=None,
                    completed_at=None,
                )
                st.rerun()

    st.divider()

    # Module content
    content = load_module_content(mid)
    if content:
        st.markdown(content)
    else:
        st.warning(
            f"Module content file not yet available.  \n"
            f"Expected at: `course/modules/module_{mid:02d}.md`  \n\n"
            f"Coming soon."
        )
        # Show outline info as fallback
        outline_path = os.path.join(
            os.path.dirname(__file__), "course", "COURSE_OUTLINE.md"
        )
        if os.path.exists(outline_path):
            outline = Path(outline_path).read_text(encoding="utf-8")
            # Find module section
            marker = f"### Module {mid}:"
            if marker in outline:
                start = outline.index(marker)
                # Find end (next ### or ---)
                rest = outline[start + len(marker) :]
                end_markers = ["\n### ", "\n## ", "\n---"]
                end = len(rest)
                for em in end_markers:
                    idx = rest.find(em)
                    if idx != -1 and idx < end:
                        end = idx
                section = marker + rest[:end]
                with st.expander("Preview from Course Outline", expanded=True):
                    st.markdown(section)

    st.divider()

    # Reading checklist
    st.subheader("Reading Checklist")
    # Get readings from module content or outline
    if content:
        readings = extract_readings_from_md(content)
    else:
        readings = extract_readings_from_outline(mid)

    if readings:
        # Ensure all items exist in DB
        item_ids = []
        for r in readings:
            rid = ensure_reading_item(conn, mid, r)
            item_ids.append(rid)
        # Reload from DB to get current status
        db_items = get_reading_items(conn, mid)
        db_map = {item["reading_item"]: item for item in db_items}
        for r in readings:
            item = db_map.get(r)
            if item:
                checked = st.checkbox(
                    r,
                    value=bool(item["is_completed"]),
                    key=f"read_{mid}_{item['id']}",
                )
                if checked != bool(item["is_completed"]):
                    update_reading_item(conn, item["id"], checked)
                    st.rerun()
    else:
        st.caption("No readings detected for this module yet.")

    st.divider()

    # Notes
    st.subheader("Personal Notes")
    notes_val = progress.get("notes") or ""
    notes = st.text_area(
        "Your notes for this module:",
        value=notes_val,
        height=200,
        key=f"notes_{mid}",
        label_visibility="collapsed",
    )
    if notes != notes_val:
        upsert_progress(conn, mid, notes=notes)

    st.divider()

    # Essay draft
    st.subheader("Essay Draft")
    essay_val = progress.get("essay_draft") or ""
    essay = st.text_area(
        "Essay draft for this module:",
        value=essay_val,
        height=300,
        key=f"essay_{mid}",
        label_visibility="collapsed",
    )
    if essay != essay_val:
        upsert_progress(conn, mid, essay_draft=essay)

    # Overall progress bar at bottom
    st.divider()
    completed_count = get_completion_counts(conn)[0]
    st.caption(f"Overall course progress: {completed_count}/{TOTAL_MODULES}")
    st.progress(completed_count / TOTAL_MODULES)


# ---------------------------------------------------------------------------
# Page: Database Explorer
# ---------------------------------------------------------------------------

elif st.session_state.page == "db_explorer":
    st.title("\u2626 Database Explorer")
    st.caption("Browse the patristic reference database")

    tab_names = ["Authors", "Texts", "Councils", "Heresies", "Theological Concepts"]
    tabs = st.tabs(tab_names)

    # --- Authors ---
    with tabs[0]:
        search = st.text_input(
            "Search authors", key="author_search", placeholder="Name, era, tradition..."
        )
        query = "SELECT * FROM authors"
        params = []
        if search:
            query += " WHERE name LIKE ? OR era LIKE ? OR tradition LIKE ? OR biography LIKE ?"
            pat = f"%{search}%"
            params = [pat, pat, pat, pat]
        query += " ORDER BY birth_year"
        rows = conn.execute(query, params).fetchall()
        st.caption(f"{len(rows)} author(s) found")
        for row in rows:
            r = dict(row)
            dates = ""
            if r.get("birth_year") or r.get("death_year"):
                by = r.get("birth_year") or "?"
                dy = r.get("death_year") or "?"
                dates = f" ({by}--{dy})"
            header = f"{r['name']}{dates}"
            if r.get("title"):
                header += f" -- *{r['title']}*"
            with st.expander(header):
                cols = st.columns(3)
                cols[0].markdown(f"**Era:** {r.get('era', 'Unknown')}")
                cols[1].markdown(f"**Tradition:** {r.get('tradition', 'Unknown')}")
                cols[2].markdown(
                    f"**Saint:** {'Yes' if r.get('is_saint') else 'No'} | "
                    f"**Church Father:** {'Yes' if r.get('is_church_father') else 'No'}"
                )
                if r.get("episcopal_see"):
                    st.markdown(f"**Episcopal See:** {r['episcopal_see']}")
                if r.get("feast_day"):
                    st.markdown(f"**Feast Day:** {r['feast_day']}")
                if r.get("biography"):
                    st.markdown(f"**Biography:** {r['biography']}")
                if r.get("theological_significance"):
                    st.markdown(
                        f"**Theological Significance:** {r['theological_significance']}"
                    )

    # --- Texts ---
    with tabs[1]:
        col_s1, col_s2 = st.columns(2)
        with col_s1:
            text_search = st.text_input(
                "Search texts", key="text_search", placeholder="Title, genre..."
            )
        with col_s2:
            genres = conn.execute(
                "SELECT DISTINCT genre FROM texts WHERE genre IS NOT NULL ORDER BY genre"
            ).fetchall()
            genre_list = ["All"] + [g["genre"] for g in genres]
            genre_filter = st.selectbox("Filter by genre", genre_list, key="genre_filter")

        query = """
            SELECT t.*, a.name as author_name
            FROM texts t
            LEFT JOIN authors a ON t.author_id = a.id
            WHERE 1=1
        """
        params = []
        if text_search:
            query += " AND (t.title LIKE ? OR t.summary LIKE ?)"
            pat = f"%{text_search}%"
            params += [pat, pat]
        if genre_filter != "All":
            query += " AND t.genre = ?"
            params.append(genre_filter)
        query += " ORDER BY t.date_composed_year"
        rows = conn.execute(query, params).fetchall()
        st.caption(f"{len(rows)} text(s) found")
        for row in rows:
            r = dict(row)
            header = f"{r['title']}"
            if r.get("author_name"):
                header += f" -- {r['author_name']}"
            if r.get("date_composed"):
                header += f" ({r['date_composed']})"
            with st.expander(header):
                cols = st.columns(3)
                cols[0].markdown(f"**Genre:** {r.get('genre', 'Unknown')}")
                cols[1].markdown(
                    f"**Language:** {r.get('original_language', 'Unknown')}"
                )
                cols[2].markdown(f"**Authentic:** {'Yes' if r.get('is_authentic') else 'Disputed'}")
                if r.get("summary"):
                    st.markdown(f"**Summary:** {r['summary']}")
                refs = []
                if r.get("patrologia_graeca"):
                    refs.append(f"PG {r['patrologia_graeca']}")
                if r.get("patrologia_latina"):
                    refs.append(f"PL {r['patrologia_latina']}")
                if r.get("sources_chretiennes"):
                    refs.append(f"SC {r['sources_chretiennes']}")
                if r.get("cpg_number"):
                    refs.append(f"CPG {r['cpg_number']}")
                if refs:
                    st.markdown(f"**References:** {' | '.join(refs)}")
                if r.get("source_edition"):
                    st.markdown(f"**Edition:** {r['source_edition']}")
                if r.get("english_translation"):
                    st.markdown(f"**English Translation:** {r['english_translation']}")
                if r.get("source_url"):
                    st.markdown(f"**[Source]({r['source_url']})**")

    # --- Councils ---
    with tabs[2]:
        rows = conn.execute(
            "SELECT * FROM councils ORDER BY year"
        ).fetchall()
        st.caption(f"{len(rows)} council(s)")
        for row in rows:
            r = dict(row)
            header = f"{r['name']} ({r['year']})"
            if r.get("council_type"):
                header += f" -- {r['council_type']}"
            with st.expander(header):
                cols = st.columns(3)
                cols[0].markdown(f"**Location:** {r.get('location', 'Unknown')}")
                cols[1].markdown(f"**Convened by:** {r.get('convened_by', 'Unknown')}")
                cols[2].markdown(f"**Bishops:** {r.get('number_of_bishops', 'Unknown')}")
                if r.get("primary_issue"):
                    st.markdown(f"**Primary Issue:** {r['primary_issue']}")
                if r.get("dogmatic_definitions"):
                    st.markdown(
                        f"**Dogmatic Definitions:** {r['dogmatic_definitions']}"
                    )
                if r.get("canons_summary"):
                    st.markdown(f"**Canons:** {r['canons_summary']}")
                if r.get("heresies_condemned"):
                    st.markdown(
                        f"**Heresies Condemned:** {r['heresies_condemned']}"
                    )
                if r.get("key_figures"):
                    st.markdown(f"**Key Figures:** {r['key_figures']}")
                if r.get("significance"):
                    st.markdown(f"**Significance:** {r['significance']}")

    # --- Heresies ---
    with tabs[3]:
        search = st.text_input(
            "Search heresies", key="heresy_search", placeholder="Name, founder..."
        )
        query = "SELECT * FROM heresies"
        params = []
        if search:
            query += " WHERE name LIKE ? OR founder LIKE ? OR core_error LIKE ?"
            pat = f"%{search}%"
            params = [pat, pat, pat]
        query += " ORDER BY name"
        rows = conn.execute(query, params).fetchall()
        st.caption(f"{len(rows)} heresy/heresies found")
        for row in rows:
            r = dict(row)
            header = r["name"]
            if r.get("founder"):
                header += f" (founded by {r['founder']})"
            with st.expander(header):
                if r.get("period"):
                    st.markdown(f"**Period:** {r['period']}")
                st.markdown(f"**Core Error:** {r['core_error']}")
                if r.get("orthodox_refutation"):
                    st.markdown(
                        f"**Orthodox Refutation:** {r['orthodox_refutation']}"
                    )
                if r.get("condemned_at"):
                    st.markdown(f"**Condemned at:** {r['condemned_at']}")
                if r.get("key_refuters"):
                    st.markdown(f"**Key Refuters:** {r['key_refuters']}")
                if r.get("modern_echoes"):
                    st.markdown(f"**Modern Echoes:** {r['modern_echoes']}")

    # --- Theological Concepts ---
    with tabs[4]:
        col_s1, col_s2 = st.columns(2)
        with col_s1:
            search = st.text_input(
                "Search concepts",
                key="concept_search",
                placeholder="Term, definition...",
            )
        with col_s2:
            categories = conn.execute(
                "SELECT DISTINCT category FROM theological_concepts WHERE category IS NOT NULL ORDER BY category"
            ).fetchall()
            cat_list = ["All"] + [c["category"] for c in categories]
            cat_filter = st.selectbox(
                "Filter by category", cat_list, key="cat_filter"
            )

        query = "SELECT * FROM theological_concepts WHERE 1=1"
        params = []
        if search:
            query += " AND (term LIKE ? OR definition LIKE ? OR term_greek LIKE ?)"
            pat = f"%{search}%"
            params += [pat, pat, pat]
        if cat_filter != "All":
            query += " AND category = ?"
            params.append(cat_filter)
        query += " ORDER BY term"
        rows = conn.execute(query, params).fetchall()
        st.caption(f"{len(rows)} concept(s) found")
        for row in rows:
            r = dict(row)
            header = r["term"]
            if r.get("term_greek"):
                header += f" ({r['term_greek']})"
            if r.get("term_transliteration"):
                header += f" [{r['term_transliteration']}]"
            with st.expander(header):
                if r.get("category"):
                    st.markdown(f"**Category:** {r['category']}")
                st.markdown(f"**Definition:** {r['definition']}")
                if r.get("orthodox_position"):
                    st.markdown(
                        f"**Orthodox Position:** {r['orthodox_position']}"
                    )
                if r.get("heterodox_contrasts"):
                    st.markdown(
                        f"**Heterodox Contrasts:** {r['heterodox_contrasts']}"
                    )
                if r.get("scriptural_basis"):
                    st.markdown(f"**Scriptural Basis:** {r['scriptural_basis']}")
                if r.get("development_history"):
                    st.markdown(
                        f"**Development History:** {r['development_history']}"
                    )

conn.close()
