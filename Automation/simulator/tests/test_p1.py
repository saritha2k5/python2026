
from playwright.sync_api import sync_playwright

with sync_playwright() as p:

    # Launch browser
    browser = p.chromium.launch(headless=False)

    # Create browser context
    page = browser.new_page()

    # Open website
    page.goto("https://www.google.com")

    # Print page title
    print("Page Title:", page.title())

    # Enter search text
    page.locator("textarea[name='q']").fill("Playwright Python")

    # Click Google Search
    page.keyboard.press("Enter")

    # Wait for results
    page.wait_for_timeout(3000)

    # Print current URL
    print("Current URL:", page.url)

    # Close browser
    browser.close()
