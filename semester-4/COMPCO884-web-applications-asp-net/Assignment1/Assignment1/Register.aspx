<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Assignment1.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2><%: Title %></h2>
    <link href="style.css" rel="stylesheet"/>
    <div class="table row">
        <div class="col-md-2">
            <asp:Label ID="firstNameLabel" runat="server" Text="First Name" CssClass="column1"></asp:Label>
        </div>
        <div class="col-md-2">
            <asp:TextBox ID="firstNameTextBox" runat="server" CssClass="column2"></asp:TextBox> 
        </div>
        <div class="col-md-2">
            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator1"
                runat="server"
                ErrorMessage="First name is required"
                SetFocusOnError="true"
                ControlToValidate="firstNameTextBox"
                Text="Required"
                CssClass="column3">
            </asp:RequiredFieldValidator>
        </div>
    </div>
    <div class="table row">
        <div class="col-md-2">
            <asp:Label ID="lastNameLabel" runat="server" Text="Last Name" CssClass="column1"></asp:Label>
        </div>
        <div class="col-md-2">
            <asp:TextBox ID="lastNameTextBox" runat="server" CssClass="column2"></asp:TextBox> 
        </div>
        <div class="col-md-2">
            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator2"
                runat="server"
                ErrorMessage="Last name is required"
                SetFocusOnError="true"
                ControlToValidate="lastNameTextBox"
                Text="Required"
                CssClass="column3">
            </asp:RequiredFieldValidator>
        </div>
    </div>
    <div class="table row">
        <div class="col-md-2">
            <asp:Label ID="divisionLabel" runat="server" Text="Division" CssClass="column1"></asp:Label>
        </div>
        <div class="col-md-2">
            <asp:DropDownList ID="divisionDropDownList" runat="server" DataSourceID="divisionSqlDataSource" DataTextField="division_name" DataValueField="division_id"></asp:DropDownList>
            <asp:SqlDataSource ID="divisionSqlDataSource" runat="server" ConnectionString="<%$ ConnectionStrings:HASCConnectionString %>" SelectCommand="SELECT [division_id], [division_name] FROM [divisions]"></asp:SqlDataSource>
        </div>
        <div class="col-md-2">
            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator3"
                runat="server"
                Display="Dynamic"
                ErrorMessage="Division is required"
                SetFocusOnError="true"
                ControlToValidate="divisionDropDownList"
                Text="Required"
                CssClass="column3">
            </asp:RequiredFieldValidator>
        </div>
    </div>
    <div class="table row">
        <div class="col-md-2">
            <asp:Label ID="emailLabel" runat="server" Text="Email" CssClass="column1"></asp:Label>
        </div>
        <div class="col-md-2">
            <asp:TextBox ID="emailTextBox" runat="server" CssClass="column2"></asp:TextBox> 
        </div>
        <div class="col-md-2">
            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator4"
                runat="server"
                ErrorMessage="Email is required"
                SetFocusOnError="true"
                ControlToValidate="emailTextBox"
                Text="Required"
                CssClass="column3">
            </asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Invalid Email" ControlToValidate="emailTextBox" SetFocusOnError="true" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"></asp:RegularExpressionValidator>
        </div>
    </div>
    <div class="table row">
        <div class="col-md-2">
            <asp:Label ID="birthDateLabel" runat="server" Text="Birth date" CssClass="column1"></asp:Label>
        </div>
        <div class="col-md-2">
            <asp:TextBox ID="birthDateTextBox" runat="server" TextMode="Date" CssClass="column2"></asp:TextBox> 
        </div>
        <div class="col-md-2">
            <asp:RequiredFieldValidator
                ID="RequiredFieldValidator5"
                runat="server"
                ErrorMessage="Birth date is required"
                SetFocusOnError="true"
                ControlToValidate="birthDateTextBox"
                Text="Required"
                CssClass="column3">
            </asp:RequiredFieldValidator>
        </div>
    </div>
    <div class="table row">
        <div class="col-md-2">
            
        </div>
        <div class="col-md-2">
            <asp:Button ID="submitButton" runat="server" Text="Submit" OnClick="SubmitButton_Click" />
            <asp:Button ID="cancelButton" runat="server" Text="Cancel" OnClick="CancelButton_Click" CausesValidation="false" />
        </div>
        <div class="col-md-2">
        </div>
    </div>
    <br />
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" />
    <asp:Literal ID="outputLiteral" runat="server"></asp:Literal>
</asp:Content>
