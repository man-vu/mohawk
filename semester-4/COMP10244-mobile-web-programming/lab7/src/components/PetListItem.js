const PetListItem = (props) => <tr>
    <td>{props.data.id}</td>
    <td>{props.data.animal}</td>
    <td>{props.data.description}</td>
    <td>{props.data.age}</td>
    <td>{props.data.price}</td>
</tr>

export default PetListItem