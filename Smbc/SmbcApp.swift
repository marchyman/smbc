//
// Copyright 2025 Marco S Hyman
// https://www.snafu.org/
//

import Gallery
import SwiftUI
import Schedule
import UDF

@main
struct SmbcApp: App {
    private var galleryStore = Store(initialState: GalleryState(),
                                     reduce: GalleryReducer(),
                                     name: "Gallery Store")
    private var scheduleStore = Store(initialState: ScheduleState(),
                                      reduce: ScheduleReducer(),
                                      name: "Schedule Store")
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(galleryStore)
                .environment(scheduleStore)
        }
    }
}
