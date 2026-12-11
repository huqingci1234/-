// Copyright (C) 2026 Pilipala. SPDX-License-Identifier: GPL-3.0-only

import SwiftUI

struct YuhuyanSupportPromptView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 22) {
            Text("支持尤湖沿影视")
                .font(.largeTitle.weight(.bold))
                .multilineTextAlignment(.center)

            Text("如果这款播放器给您带来了方便，欢迎扫码支持尤湖沿影视持续维护与更新。每一份支持，都是我们继续完善软件的动力。")
                .font(.title3)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

            Image("YuhuyanReward", bundle: .module)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 420)
                .clipShape(RoundedRectangle(cornerRadius: 18))

            Text("感谢您支持尤湖沿影视！")
                .font(.headline)
                .foregroundStyle(.secondary)

            Button("稍后再说") {
                dismiss()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(36)
        .frame(maxWidth: 760, maxHeight: .infinity)
        .background(Color.black.opacity(0.92))
    }
}
