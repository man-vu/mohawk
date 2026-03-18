<%@ Page Title="Enter a New Score" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NewScore.aspx.cs" Inherits="Assignment1.NewScore" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2><%: Title %></h2>
    <asp:Label ID="Labl3" runat="server" Text="Referee: "></asp:Label>
    <asp:DropDownList ID="selectedReferee"
        runat="server"
        DataSourceID="refereeSqlDataSource"
        DataTextField="referee_name"
        DataValueField="person_id"
        AutoPostBack="True">
    </asp:DropDownList>
    <asp:GridView ID="gameManagerGridView" runat="server" DataSourceID="managedGamesSQLDataSource" AutoGenerateColumns="False" DataKeyNames="game_id" CssClass="table-condensed">
        <Columns>
            <asp:CommandField ShowEditButton="true" />
            <asp:BoundField DataField="game_id" HeaderText="ID" ReadOnly="True" SortExpression="game_id" />
            <asp:BoundField DataField="game_date" HeaderText="Date" ReadOnly="True" DataFormatString="{0:d}" SortExpression="game_date" />
            <asp:BoundField DataField="field" HeaderText="Field" ReadOnly="True" SortExpression="field" />
            <asp:BoundField DataField="home_team_id" HeaderText="Home Team ID" ReadOnly="True" SortExpression="home_team_id" />
            <asp:BoundField DataField="home_team_score" HeaderText="Score" SortExpression="home_team_score" />
            <asp:BoundField DataField="away_team_id" HeaderText="Away Team ID" ReadOnly="True" SortExpression="away_team_id" />
            <asp:BoundField DataField="away_team_score" HeaderText="Score" SortExpression="away_team_score" />
            <asp:BoundField DataField="game_notes" HeaderText="Game Notes" SortExpression="game_notes" />
        </Columns>

    </asp:GridView>
    <asp:SqlDataSource
        ID="managedGamesSQLDataSource"
        runat="server"
        ConnectionString="<%$ ConnectionStrings:HASCConnectionString %>"
        SelectCommand="SELECT [game_id], [game_date], [field], [home_team_id], [home_team_score], [away_team_id], [away_team_score], [referee_id], [game_notes] FROM [games] WHERE [referee_id] = @referee_id"
        UpdateCommand="UPDATE [games] SET  [home_team_score] = @home_team_score,
                                           [away_team_score] = @away_team_score,
                                           [game_notes] = @game_notes WHERE [game_id] = @game_id">
        <SelectParameters>
            <asp:ControlParameter ControlID="selectedReferee" Name="referee_id" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
        <DeleteParameters>
            <asp:Parameter Name="game_id" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="game_id" Type="Int32" />
            <asp:Parameter DbType="Date" Name="game_date" />
            <asp:Parameter Name="field" Type="String" />
            <asp:Parameter Name="home_team_id" Type="Int32" />
            <asp:Parameter Name="home_team_score" Type="Int32" />
            <asp:Parameter Name="away_team_id" Type="Int32" />
            <asp:Parameter Name="away_team_score" Type="Int32" />
            <asp:Parameter Name="referee_id" Type="Int32" />
            <asp:Parameter Name="game_notes" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter DbType="Date" Name="game_date" />
            <asp:Parameter Name="field" Type="String" />
            <asp:Parameter Name="home_team_id" Type="Int32" />
            <asp:Parameter Name="home_team_score" Type="Int32" />
            <asp:Parameter Name="away_team_id" Type="Int32" />
            <asp:Parameter Name="away_team_score" Type="Int32" />
            <asp:Parameter Name="referee_id" Type="Int32" />
            <asp:Parameter Name="game_notes" Type="String" />
            <asp:Parameter Name="game_id" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource
        ID="refereeSqlDataSource"
        runat="server"
        ConnectionString="<%$ ConnectionStrings:HASCConnectionString %>"
        SelectCommand="SELECT persons.person_id as person_id, CONCAT(first_name, ' ', last_name) as referee_name 
                        FROM persons
                        WHERE referee = 1
                        ORDER BY referee_name"></asp:SqlDataSource>
</asp:Content>
