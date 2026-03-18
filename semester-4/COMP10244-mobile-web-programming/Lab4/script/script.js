// @author: Man Vu
// @student Number: 000801665
// * Statement of authorship: This assignment was created by Man Vu and is not available to anyone 

$(document).ready(function () {
    $(document).width();
    window.screen.width
    $(window).width()

    let appendToTable = `
        <thead>
        <tr>
            <th></th>
            <th>Width</th>
            <th>Height</th>
        </tr>
        </thead>
        <tbody>
            <tr>
                <th>Page</th>
                <td>${$(document).width()}</td>
                <td>${$(document).height()}</td>
            </tr>
            <tr>
                <th>Screen</th>
                <td>${window.screen.width}</td>
                <td>${window.screen.height}</td>
            </tr>
            <tr>
                <th>ViewPort</th>
                <td>${$(window).width()}</td>
                <td>${$(window).height()}</td>
            </tr>
        </tbody>`;

    $(appendToTable).appendTo("#viewport-dimensions")
});