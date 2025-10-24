// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SafeDocs {
    struct FileRef { string ipfsHash; uint timestamp; }
    mapping(address => FileRef[]) private files;

    event FileAdded(address user, string ipfsHash);

    function addFile(string memory hash) public {
        files[msg.sender].push(FileRef(hash, block.timestamp));
        emit FileAdded(msg.sender, hash);
    }

    function myFiles() public view returns (FileRef[] memory) {
        return files[msg.sender];
    }
}
