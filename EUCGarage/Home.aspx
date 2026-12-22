<%@ Page Title="Dashboard | EUC Garage" Language="C#" MasterPageFile="~/Site.Master" %>
<asp:Content ID="DashboardContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-heading"><div><p class="eyebrow">EUC GARAGE</p><h1>Dashboard</h1><p class="muted">View our cars and their service information.</p></div><a class="button secondary" href="Collection.aspx">Explore collection →</a></div>
    <section class="hero">
        <div class="hero-copy"><p class="eyebrow">WELCOME</p><h2>Welcome to our garage.</h2><p>This website shows the cars in our garage, their information and maintenance schedules.</p><a class="button primary" href="Collection.aspx">View vehicles</a></div>
    </section>
    <section class="stats" aria-label="Garage summary">
        <article class="stat"><span>Collection</span><strong>03</strong><p>Vehicles in the garage</p></article>
        <article class="stat"><span>Road ready</span><strong>02</strong><p>Ready to drive</p></article>
        <article class="stat"><span>Service planned</span><strong>01</strong><p>Inspection scheduled</p></article>
    </section>
    <section class="panel"><h2>Before every drive</h2><div class="tips"><article><h3>01 / Tyres</h3><p>Check cold tyre pressures and look for visible damage.</p></article><article><h3>02 / Visibility</h3><p>Make sure lights, mirrors and windscreen are clean.</p></article><article><h3>03 / Fluids</h3><p>Follow your vehicle handbook for safe fluid level checks.</p></article></div></section>
</asp:Content>
