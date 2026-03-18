<%@ Page Title="Recent Scores" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Recent.aspx.cs" Inherits="Assignment1.Recent" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2><%: Title %></h2>
    <asp:GridView 
        runat="server"
        AutoGenerateColumns="False"
        DataSourceID="SqlDataSource1" 
        EnableViewState="False" CssClass="table-condensed">
        <Columns>
            <asp:BoundField DataField="game_date" DataFormatString="{0:d}" HeaderText="Date" SortExpression="game_date" />
            <asp:BoundField DataField="team_name" HeaderText="Away" SortExpression="team_name" />
            <asp:BoundField DataField="away_team_score" HeaderText="Score" SortExpression="away_team_score" />
            <asp:BoundField DataField="team_name1" HeaderText="Home" SortExpression="team_name1" />
            <asp:BoundField DataField="home_team_score" HeaderText="Score" SortExpression="home_team_score" />
        </Columns>

    </asp:GridView>
    <asp:SqlDataSource 
        ID="SqlDataSource1" 
        runat="server" 
        ConnectionString="<%$ ConnectionStrings:HASCConnectionString %>" 
        SelectCommand="SELECT TOP(10) game_date, a.team_name, away_team_score, h.team_name, home_team_score
                        FROM games g JOIN teams h ON g.home_team_id = h.team_id 
			                         JOIN teams a ON g.away_team_id = a.team_id
                        WHERE home_team_score IS NOT NULL AND away_team_score IS NOT NULL 
                        ORDER BY game_date DESC">
    </asp:SqlDataSource>
</asp:Content>
