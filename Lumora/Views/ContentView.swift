////
////  ContentView.swift
////  Lumora
////
////  Created by Angad Kumar on 7/25/26.
////
//
//import SwiftUI
//
//struct ContentView: View {
//    @EnvironmentObject var viewModel: MainViewModel
//    
//    var body: some View {
//        NavigationSplitView {
//            SidebarView()
//        } detail: {
//            EditorView()
//                .toolbar {
//                    ToolbarItem(placement: .status) {
//                        StatusIndicatorView(state: viewModel.appState)
//                    }
//                }
//        }
//        .frame(minWidth: 900, minHeight: 600)
//    }
//}
//
//#Preview {
//    ContentView()
//}
