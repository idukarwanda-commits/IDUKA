import streamlit as st

st.title("🏪 SMART IDUKA")
st.caption("Your complete business management system")

pages = {
    "MAIN": [
        st.Page("innovation/SMART IDUKA.py", title="Dashboard", icon="🏠", default=True),
    ],
    "BUSINESS MANAGEMENT": [
        st.Page("innovation/pages/1_Customers.py", title="Customers", icon="👥"),
        st.Page("innovation/pages/2_Products.py", title="Products", icon="📦"),
        st.Page("innovation/pages/3_Sales.py", title="Sales", icon="🛒"),
        st.Page("innovation/pages/4_Inventory.py", title="Inventory", icon="📊"),
        st.Page("innovation/pages/5_Debts.py", title="Debts", icon="💳"),
    ],
    "ANALYTICS & SECURITY": [
        st.Page("innovation/pages/6_Financial_Reports.py", title="Financial Reports", icon="📈"),
        st.Page("innovation/pages/7_Audit_Monitoring.py", title="Audit Monitoring", icon="🔐"),
    ],
    "ACCOUNT": [
        st.Page("innovation/pages/8_Profile_Settings.py", title="Profile & Settings", icon="👤"),
    ],

"AI INTELLIGENCE": [
    st.Page(
        "innovation/pages/9_AI_Assistant.py",
        title="AI Business Assistant",
        icon="🤖"
    ),
],
}

navigation = st.navigation(pages, position="top")
navigation.run()
