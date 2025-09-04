import pytest

# レポートのタイトルを変更するフック
def pytest_html_report_title(report):
    """HTMLレポートのタイトルを変更します。"""
    print("1️⃣ pytest_html_report_title")
    report.title = "Custom Test Report"

# レポートのテーブルヘッダーをカスタマイズするフック
@pytest.hookimpl(hookwrapper=True)
def pytest_html_results_table_header(cells):
    """テスト結果テーブルのヘッダーから 'Duration' 列を削除します。"""
    print("2️⃣ pytest_html_results_table_header")
    yield
    # 'Duration' を持つ th タグを見つけて削除
    # cells は list のように振る舞うため、走査して条件に合うものを削除
    cells[:] = [cell for cell in cells if "Duration" not in str(cell)]


# レポートのテーブル行をカスタマイズするフック
@pytest.hookimpl(hookwrapper=True)
def pytest_html_results_table_row(report, cells):
    """テスト結果テーブルの各行から 'Duration' に対応するセルを削除します。"""
    print("3️⃣ pytest_html_results_table_row")
    yield
    # 'Duration' 列は通常3番目 (インデックス2) のため、そのセルを削除
    if len(cells) > 2:
        del cells[2]
