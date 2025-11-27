//
//  QuestionEditorCard.swift
//  PollPal
//
//  Created by student on 27/11/25.
//

import SwiftUI

struct QuestionEditorCard: View {
    @Binding var question: Question
    @State private var expandedTypePicker = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            // Title
            TextField("Judul Pertanyaan", text: $question.title)
                .font(.system(size: 20, weight: .semibold))
                .padding(.bottom, 4)

            // Description (optional)
            TextField("Deskripsi singkat...", text: Binding(
                get: { question.description ?? "" },
                set: { question.description = $0 }
            ))
            .font(.system(size: 14))
            .foregroundColor(.gray)

            // Question Type Picker
            HStack {
                Text(question.type.rawValue.capitalized)
                    .font(.system(size: 14, weight: .medium))

                Spacer()

                Menu {
                    ForEach(QuestionType.allCases) { type in
                        Button(type.rawValue.capitalized) {
                            question.type = type
                        }
                    }
                } label: {
                    Label("Type", systemImage: "chevron.down")
                        .foregroundColor(.gray)
                }
            }
            .padding(.vertical, 6)
            .padding(.horizontal, 10)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)

            // Render actual input preview
            QuestionRenderer(question: $question)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.1), radius: 5, y: 2)
        )
    }
}
