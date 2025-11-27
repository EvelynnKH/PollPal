//
//  QuestionRendered.swift
//  PollPal
//
//  Created by student on 27/11/25.
//

import Foundation
import SwiftUI

struct QuestionRenderer: View {
    @Binding var question: Question

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(question.title)
                .font(.headline)

            switch question.type {

            case .shortAnswer:
                TextField("Jawaban...", text: Binding(
                    get: { question.answer?.value as? String ?? "" },
                    set: { question.answer = AnyCodable($0) }
                ))
                .textFieldStyle(.roundedBorder)

            case .paragraph:
                TextEditor(text: Binding(
                    get: { question.answer?.value as? String ?? "" },
                    set: { question.answer = AnyCodable($0) }
                ))
                .frame(minHeight: 100)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))

            case .multipleChoice:
                ForEach(question.options.indices, id: \.self) { idx in
                    HStack {
                        RadioButton(
                            selected: Binding(
                                get: { question.answer?.value as? String },
                                set: { question.answer = AnyCodable($0) }
                            ),
                            value: question.options[idx]
                        )
                        Text(question.options[idx])
                    }
                }

            case .checkboxes:
                ForEach(question.options.indices, id: \.self) { idx in
                    Toggle(question.options[idx], isOn: Binding(
                        get: {
                            let arr = question.answer?.value as? [String] ?? []
                            return arr.contains(question.options[idx])
                        },
                        set: { checked in
                            var arr = question.answer?.value as? [String] ?? []
                            if checked { arr.append(question.options[idx]) }
                            else { arr.removeAll { $0 == question.options[idx] } }
                            question.answer = AnyCodable(arr)
                        }
                    ))
                }

            case .dropdown:
                Picker("Choose", selection: Binding(
                    get: { question.answer?.value as? String ?? "" },
                    set: { question.answer = AnyCodable($0) }
                )) {
                    ForEach(question.options, id: \.self) { option in
                        Text(option).tag(option)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .frame(maxWidth: .infinity, alignment: .leading)

            case .linearScale:
                if let range = question.scaleRange {
                    HStack {
                        ForEach(range, id: \.self) { num in
                            Button(action: {
                                question.answer = AnyCodable(num)
                            }) {
                                Text("\(num)")
                                    .padding(8)
                                    .background(
                                        (question.answer?.value as? Int == num)
                                        ? Color.blue : Color.gray.opacity(0.2)
                                    )
                                    .foregroundColor(.primary)
                                    .cornerRadius(6)
                            }
                        }
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }
}
