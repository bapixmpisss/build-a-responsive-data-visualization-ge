pragma solidity ^0.8.0;

import "https://github.com/OpenZeppelin/openzeppelin-solidity/contracts/access/Ownable.sol";

contract ResponsiveDataVisualizationGenerator is Ownable {

    struct Visualization {
        string title;
        string xAxisLabel;
        string yAxisLabel;
        uint[] data;
    }

    mapping (address => Visualization[]) public visualizations;

    function createVisualization(string memory _title, string memory _xAxisLabel, string memory _yAxisLabel, uint[] memory _data) public {
        Visualization memory newVisualization = Visualization(_title, _xAxisLabel, _yAxisLabel, _data);
        visualizations[msg.sender].push(newVisualization);
    }

    function getVisualization(address _owner, uint _index) public view returns (string memory, string memory, string memory, uint[] memory) {
        Visualization memory visualization = visualizations[_owner][_index];
        return (visualization.title, visualization.xAxisLabel, visualization.yAxisLabel, visualization.data);
    }

    function updateVisualization(address _owner, uint _index, string memory _newTitle, string memory _newXAxisLabel, string memory _newYAxisLabel, uint[] memory _newData) public {
        Visualization storage visualization = visualizations[_owner][_index];
        visualization.title = _newTitle;
        visualization.xAxisLabel = _newXAxisLabel;
        visualization.yAxisLabel = _newYAxisLabel;
        visualization.data = _newData;
    }

    function deleteVisualization(address _owner, uint _index) public {
        delete visualizations[_owner][_index];
    }
}