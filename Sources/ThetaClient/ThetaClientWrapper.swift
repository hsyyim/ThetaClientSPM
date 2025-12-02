//
//  ThetaClientWrapper.swift
//  ThetaClientSPM
//
//  ThetaClient SPM 래퍼
//  이 파일은 ThetaClient 프레임워크를 SPM에서 사용할 수 있도록 하는 래퍼입니다.
//

import Foundation

#if canImport(THETAClient)
@_exported import THETAClient
#endif

// MARK: - ThetaClient SPM 정보

/// ThetaClient SPM 버전 및 빌드 정보
public struct ThetaClientSPMInfo {
    /// SPM 패키지 버전 (원본버전-빌드날짜 형식)
    public static let version = "1.9.1-20250818-152446"
    
    /// 원본 ThetaClient 버전
    public static let originalVersion = "1.9.1"
    
    /// 프레임워크 타입
    public static let frameworkType = "Binary"
    
    /// 빌드 날짜
    public static let buildDate = "20250818-152446"
    
    /// 변환 도구 버전
    public static let converterVersion = "2.0.0"
    
    /// 모든 정보를 포함한 설명
    public static var fullInfo: String {
        return """
        ThetaClient SPM Package Information:
        - SPM Version: \(version)
        - Original ThetaClient Version: \(originalVersion)
        - Framework Type: \(frameworkType)
        - Build Date: \(buildDate)
        - Converter Version: \(converterVersion)
        """
    }
    
    /// 간단한 버전 정보
    public static var shortInfo: String {
        return "ThetaClientSPM v\(version) (original: \(originalVersion))"
    }
}

// MARK: - 편의 기능

extension ThetaClientSPMInfo {
    /// 디버그용 정보 출력
    public static func printDebugInfo() {
        print("🎯 ThetaClient SPM Debug Info:")
        print("  📦 SPM Version: \(version)")
        print("  🔢 Original Version: \(originalVersion)")
        print("  📁 Framework Type: \(frameworkType)")
        print("  📅 Build Date: \(buildDate)")
        print("  🛠  Converter Version: \(converterVersion)")
    }
    
    /// JSON 형태로 정보 반환
    public static var jsonInfo: [String: String] {
        return [
            "spmVersion": version,
            "originalVersion": originalVersion,
            "frameworkType": frameworkType,
            "buildDate": buildDate,
            "converterVersion": converterVersion
        ]
    }
}

// 필요한 경우 여기에 추가적인 편의 함수나 래퍼 코드를 작성할 수 있습니다.
