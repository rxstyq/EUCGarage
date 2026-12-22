<%@ Page Title="Workshop | EUC Garage" Language="C#" MasterPageFile="~/Site.Master" %>
<asp:Content ID="WorkshopContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-heading"><div><p class="eyebrow">ADMINISTRATION</p><h1>Workshop</h1><p class="muted">View the workshop bays and their jobs.</p></div></div>
    <section class="stats"><article class="stat"><span>Bay 01</span><strong>Free</strong><p>General inspection</p></article><article class="stat"><span>Bay 02</span><strong>Booked</strong><p>Audi A4</p></article><article class="stat"><span>Bay 03</span><strong>Free</strong><p>Cleaning and detailing</p></article></section>
    <section class="panel"><h2>Upcoming workshop jobs</h2><div class="table-wrap"><table><thead><tr><th scope="col">Job</th><th scope="col">Bay</th><th scope="col">Assigned vehicle</th><th scope="col">Priority</th></tr></thead><tbody><tr><td>Inspection</td><td>02</td><td>Audi A4</td><td>Standard</td></tr><tr><td>Prepare tools and supplies</td><td>01</td><td>—</td><td>Routine</td></tr><tr><td>Clean work surfaces</td><td>03</td><td>—</td><td>Routine</td></tr></tbody></table></div></section>
    <section class="panel"><h2>Workshop housekeeping</h2><p>Keep the workshop clean, put tools away and report damaged equipment.</p><a class="button secondary" href="Maintenance.aspx">Review service schedule →</a></section>
</asp:Content>
