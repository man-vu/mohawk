<%@ Page Title="Divisions" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Divisions.aspx.cs" Inherits="Assignment1.Divisions" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2><%: Title %></h2>
    <h3>HASC features the following divisions</h3>
    <asp:GridView runat="server" AutoGenerateColumns="False" DataSourceID="recentSqlDataSource" CssClass="table-condensed">
        <Columns>
            <asp:BoundField DataField="division_name" HeaderText="Division" SortExpression="division_name" />
        </Columns>

    </asp:GridView>
    <asp:SqlDataSource ID="recentSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HASCConnectionString %>" SelectCommand="SELECT division_name FROM divisions"></asp:SqlDataSource>
    <p>Age is determined as of March 1 of each year</p>
</asp:Content>
