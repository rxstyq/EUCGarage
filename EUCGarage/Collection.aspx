<%@ Page Title="Collection | EUC Garage" Language="C#" MasterPageFile="~/Site.Master" %>
<asp:Content ID="CollectionContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-heading"><div><p class="eyebrow">CARS</p><h1>Collection</h1><p class="muted">Here are the three cars in our garage.</p></div></div>
    <section class="feature"><img src="Content/garage.png" alt="Example of a car inside a garage" /><div><p class="eyebrow">FEATURED VEHICLE</p><h2>Mercedes C220</h2><p>A comfortable sports sedan designed for everyday use and longer trips.</p><span class="status ready">Road ready</span></div></section>
    <section class="panel"><h2>Vehicle specifications</h2><div class="table-wrap"><table><thead><tr><th scope="col">Vehicle</th><th scope="col">Type</th><th scope="col">Transmission</th><th scope="col">Status</th></tr></thead><tbody><tr><td>Mercedes C220</td><td>Sedan</td><td>Automatic</td><td><span class="status ready">Road ready</span></td></tr><tr><td>BMW 330i</td><td>Sedan</td><td>Manual</td><td><span class="status ready">Road ready</span></td></tr><tr><td>Audi A4</td><td>Estate</td><td>Automatic</td><td><span class="status planned">Inspection planned</span></td></tr></tbody></table></div></section>
    <a class="back-link" href="Home.aspx">← Back to dashboard</a>
</asp:Content>
