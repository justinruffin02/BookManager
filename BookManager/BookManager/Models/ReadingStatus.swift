//
//  ReadingStatus.swift
//  BookManager
//
//  Created by Justin Ruffin on 9/29/25.
//

enum ReadingStatus: String, CaseIterable {
    case planToRead = "Plan to read"
    case reading = "Reading"
    case read = "Read"
    case dropped = "Dropped"
    case finished = "Finished"
    case unknown = "Unknown"
}
