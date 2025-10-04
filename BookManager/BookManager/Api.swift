//
//  Api.swift
//  BookManager
//
//  Created by Justin Ruffin on 9/11/25.
//

import Foundation

func getBooks() -> [Book] {
    return [
        
            Book(
                title:"The Fellowship of the Ring",
               // image:"lotr_fellowship",
                description:"The Fellowship of the Ring by J.R.R. Tolkien is the first book in The Lord of the Rings trilogy, about Frodo Baggins and his Fellowship's perilous journey to destroy the One Ring in the fires of Mount Doom to defeat the Dark Lord Sauron and save Middle-earth from darkness. The story begins in the Shire with the hobbit Frodo inheriting the Ring from his cousin Bilbo and ends with the dissolution of the Fellowship after a major battle and the separation of Frodo and Sam from the others.",
                author:"J.R.R. Tolkien",
                
            ),
            Book(
                title:"The Two Towers",
              //  image:"lotr_towers",
                description:"The Two Towers is the second volume of J.R.R. Tolkien's The Lord of the Rings, which follows two distinct story arcs: one following Aragorn, Legolas, and Gimli as they track the hobbits Merry and Pippin and encounter the returned Gandalf and the Rohirrim, and the other following Frodo and Sam as they continue their perilous journey to destroy the One Ring, guided by the deceptive Gollum. The novel's title refers to the citadels of the corrupted wizard Saruman (Orthanc) and the Dark Lord Sauron (Barad-dûr), symbolizing the alliance of evils threatening Middle-earth.",
                author:"J.R.R. Tolkien",
            ),
            Book(
                title:"The Return of The King",
              //  image:"lotr_king",
                description:"The Return of the King is the third and final volume of J.R.R. Tolkien's epic fantasy novel, The Lord of the Rings. The book concludes the War of the Ring, detailing the final battle against the Dark Lord Sauron and the ultimate fate of the One Ring.",
                author:"J.R.R. Tolkien",
                isFavorite: true,
            ),
            Book(
                title: "Empty book",
                isFavorite: true,
                )

        
    ]
}
