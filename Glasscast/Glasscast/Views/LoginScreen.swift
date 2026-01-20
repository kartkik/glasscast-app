//
//  LoginScreen.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

struct LoginScreen: View {
    @StateObject private var viewModel = LoginViewModel()
    @FocusState private var focusedField: Field?
    
    enum Field: Hashable {
        case email, password
    }
    
    var body: some View {
        if #available(iOS 16.0, *) {
            ScrollView {
                VStack(spacing: Constants.Spacing.xl) {
                    Spacer()
                        .frame(height: 40)
                    
                    // Logo and Header
                    VStack(spacing: Constants.Spacing.lg) {
                        // Logo Container
                        ZStack {
                            RoundedRectangle(cornerRadius: Constants.CornerRadius.logo)
                                .fill(AppColors.primary)
                                .frame(width: Constants.Size.logo, height: Constants.Size.logo)
                            
                            Image(systemName: "cloud.snow.fill")
                                .font(.system(size: Constants.Size.logoIcon))
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: Constants.Spacing.xs) {
                            Text("Glasscast")
                                .font(.system(size: Constants.FontSize.title, weight: .bold))
                                .foregroundColor(AppColors.textPrimary)
                            
                            Text("Weather, clarified.")
                                .font(.system(size: Constants.FontSize.lg, weight: .regular))
                                .foregroundColor(AppColors.textTertiary)
                        }
                    }
                    
                    // Authentication Card
                    VStack(spacing: Constants.Spacing.lg) {
                        // Segmented Control
                        SegmentedControl(selectedMode: $viewModel.authMode)
                        
                        // Form Fields
                        VStack(spacing: Constants.Spacing.md) {
                            // Email Field
                            VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
                                Text("Email Address")
                                    .font(.system(size: Constants.FontSize.sm, weight: .medium))
                                    .foregroundColor(AppColors.textSecondary)
                                
                                InputField(
                                    icon: "envelope.fill",
                                    placeholder: "email@example.com",
                                    text: $viewModel.email,
                                    focusedField: $focusedField,
                                    field: .email
                                )
                            }
                            
                            // Password Field
                            VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
                                Text("Password")
                                    .font(.system(size: Constants.FontSize.sm, weight: .medium))
                                    .foregroundColor(AppColors.textSecondary)
                                
                                PasswordField(
                                    text: $viewModel.password,
                                    isVisible: $viewModel.isPasswordVisible,
                                    focusedField: $focusedField,
                                    field: .password
                                )
                            }
                            
                            // Forgot Password
                            if viewModel.authMode == .signIn {
                                HStack {
                                    Spacer()
                                    Button("Forgot Password?") {}
                                        .font(.system(size: Constants.FontSize.sm, weight: .medium))
                                        .foregroundColor(AppColors.primary)
                                }
                            }
                            
                            // Error Message
                            if let error = viewModel.errorMessage {
                                Text(error)
                                    .font(.system(size: 13))
                                    .foregroundColor(Color(hex: "#ef4444"))
                                    .padding(.vertical, 4)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            
                            // Main Action Button
                            Button(action: {
                                Task {
                                    await viewModel.authenticate()
                                }
                            }) {
                                HStack(spacing: 12) {
                                    if viewModel.isLoading {
                                        ProgressView()
                                            .tint(.white)
                                    } else {
                                        Text(viewModel.authMode == .signIn ? "Get Started" : "Create Account")
                                            .font(.system(size: 16, weight: .semibold))
                                        Image(systemName: "arrow.right")
                                            .font(.system(size: 16, weight: .semibold))
                                    }
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: Constants.Size.buttonHeight)
                                .background(AppColors.primary)
                                .cornerRadius(Constants.CornerRadius.button)
                            }
                            .buttonStyle(ScaleButtonStyle())
                            .disabled(viewModel.isLoading || viewModel.email.isEmpty || viewModel.password.isEmpty)
                            .opacity(viewModel.email.isEmpty || viewModel.password.isEmpty ? 0.6 : 1.0)
                        }
                        
                        // Divider
                        HStack(spacing: Constants.Spacing.md) {
                            Rectangle()
                                .fill(AppColors.divider)
                                .frame(height: 1)
                            
                            Text("OR CONNECT WITH")
                                .font(.system(size: Constants.FontSize.xs, weight: .medium))
                                .foregroundColor(AppColors.textPlaceholder)
                                .tracking(1.5)
                            
                            Rectangle()
                                .fill(AppColors.divider)
                                .frame(height: 1)
                        }
                        
                        // Social Auth Buttons
                        HStack(spacing: Constants.Spacing.lg) {
                            SocialAuthButton(icon: .apple)
                            SocialAuthButton(icon: .google)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(Constants.Spacing.xl)
                    .glassEffect(cornerRadius: Constants.CornerRadius.card)
                    .frame(maxWidth: Constants.Size.cardMaxWidth)
                    .padding(.horizontal, Constants.Spacing.lg)
                    
                    // Footer
                    Text("By continuing, you agree to our **Terms of Service**")
                        .font(.system(size: Constants.FontSize.sm))
                        .foregroundColor(AppColors.textQuaternary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, Constants.Spacing.xxl)
                    
                    Spacer()
                        .frame(height: 40)
                }
                .frame(maxWidth: .infinity)
            }
            .scrollDismissesKeyboard(.interactively)
            .background(
                Color.clear
                    .liquidBackground()
                    .ignoresSafeArea()
            )
        } else {
            // Fallback on earlier versions
        }
    }
}

// MARK: - Auth Mode
enum AuthMode: String {
    case signIn = "Sign In"
    case createAccount = "Create Account"
}

// MARK: - Segmented Control
struct SegmentedControl: View {
    @Binding var selectedMode: AuthMode
    
    var body: some View {
        HStack(spacing: 0) {
            SegmentButton(
                title: AuthMode.signIn.rawValue,
                isSelected: selectedMode == .signIn,
                action: { withAnimation(Constants.Animation.normal) { selectedMode = .signIn } }
            )
            
            SegmentButton(
                title: AuthMode.createAccount.rawValue,
                isSelected: selectedMode == .createAccount,
                action: { withAnimation(Constants.Animation.normal) { selectedMode = .createAccount } }
            )
        }
        .background(AppColors.glassInputBg)
        .cornerRadius(Constants.CornerRadius.button)
    }
}

// MARK: - Segment Button
struct SegmentButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: Constants.FontSize.sm, weight: .medium))
                .foregroundColor(isSelected ? .white : AppColors.textSecondary)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(isSelected ? AppColors.primary : Color.clear)
                .cornerRadius(Constants.CornerRadius.sm)
        }
        .padding(4)
    }
}

// MARK: - Input Field
struct InputField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var focusedField: FocusState<LoginScreen.Field?>.Binding
    let field: LoginScreen.Field
    
    private var isFocused: Bool {
        focusedField.wrappedValue == field
    }
    
    var body: some View {
        HStack(spacing: Constants.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: Constants.Size.iconSize))
                .foregroundColor(isFocused ? AppColors.primary : AppColors.iconDefault)
                .frame(width: Constants.Size.iconSize)
            
            TextField(placeholder, text: $text)
                .textFieldStyle(.plain)
                .font(.system(size: Constants.FontSize.md))
                .foregroundColor(AppColors.textPrimary)
                .focused(focusedField, equals: field)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(field == .email ? .emailAddress : .default)
                .submitLabel(.next)
        }
        .padding(.horizontal, Constants.Spacing.md)
        .frame(height: Constants.Size.inputHeight)
        .background(isFocused ? AppColors.glassInputFocusBg : AppColors.glassInputBg)
        .cornerRadius(Constants.CornerRadius.input)
        .overlay(
            RoundedRectangle(cornerRadius: Constants.CornerRadius.input)
                .strokeBorder(
                    isFocused ? AppColors.primary : AppColors.glassInputBorder,
                    lineWidth: isFocused ? 2 : 1
                )
        )
        .animation(Constants.Animation.normal, value: isFocused)
    }
}

// MARK: - Password Field
struct PasswordField: View {
    @Binding var text: String
    @Binding var isVisible: Bool
    var focusedField: FocusState<LoginScreen.Field?>.Binding
    let field: LoginScreen.Field
    
    private var isFocused: Bool {
        focusedField.wrappedValue == field
    }
    
    var body: some View {
        HStack(spacing: Constants.Spacing.md) {
            Image(systemName: "lock.fill")
                .font(.system(size: Constants.Size.iconSize))
                .foregroundColor(isFocused ? AppColors.primary : AppColors.iconDefault)
                .frame(width: Constants.Size.iconSize)
            
            Group {
                if isVisible {
                    TextField("••••••••", text: $text)
                        .textFieldStyle(.plain)
                } else {
                    SecureField("••••••••", text: $text)
                        .textFieldStyle(.plain)
                }
            }
            .font(.system(size: Constants.FontSize.md))
            .foregroundColor(AppColors.textPrimary)
            .focused(focusedField, equals: field)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .submitLabel(.go)
            
            Button(action: { isVisible.toggle() }) {
                Image(systemName: isVisible ? "eye.slash.fill" : "eye.fill")
                    .font(.system(size: Constants.Size.iconSize))
                    .foregroundColor(AppColors.textQuaternary)
            }
        }
        .padding(.horizontal, Constants.Spacing.md)
        .frame(height: Constants.Size.inputHeight)
        .background(isFocused ? AppColors.glassInputFocusBg : AppColors.glassInputBg)
        .cornerRadius(Constants.CornerRadius.input)
        .overlay(
            RoundedRectangle(cornerRadius: Constants.CornerRadius.input)
                .strokeBorder(
                    isFocused ? AppColors.primary : AppColors.glassInputBorder,
                    lineWidth: isFocused ? 2 : 1
                )
        )
        .animation(Constants.Animation.normal, value: isFocused)
    }
}

// MARK: - Social Auth Button
struct SocialAuthButton: View {
    enum SocialType {
        case apple
        case google
    }
    
    let icon: SocialType
    
    var body: some View {
        Button(action: {}) {
            Group {
                switch icon {
                case .apple:
                    Image(systemName: "apple.logo")
                        .font(.system(size: Constants.Size.iconSize, weight: .medium))
                        .foregroundColor(.white)
                case .google:
                    Image(systemName: "g.circle.fill")
                        .font(.system(size: Constants.Size.iconSize))
                        .foregroundColor(.white)
                }
            }
            .frame(width: Constants.Size.socialButton, height: Constants.Size.socialButton)
            .background(AppColors.glassTint)
            .cornerRadius(Constants.CornerRadius.social)
            .overlay(
                RoundedRectangle(cornerRadius: Constants.CornerRadius.social)
                    .strokeBorder(AppColors.glassBorder, lineWidth: 1)
            )
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

// MARK: - Scale Button Style
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(Constants.Animation.quick, value: configuration.isPressed)
    }
}

// MARK: - Preview
#Preview {
    LoginScreen()
}
