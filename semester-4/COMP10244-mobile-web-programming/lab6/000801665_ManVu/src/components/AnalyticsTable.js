const AnalyticsTable = (props) => <table>
    <thead>
    <tr>
        <th>Max Grade</th>
        <th>Min Grade</th>
        <th>Average Grade</th>
    </tr>
    </thead>
    <tbody>
        <tr>
            <th>{props.max_grade}</th>
            <th>{props.min_grade}</th>
            <th>{props.average_grade.toFixed(2)}</th>
        </tr>
    </tbody>
</table>

export default AnalyticsTable