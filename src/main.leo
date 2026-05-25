// hash_helper：用于计算 INIT_COMMITMENT
//
// V1.8 用法（多 owner，已部署历史合约）：
//   leo run compute_init_hash s1 s2 s3 g1 g2 g3 salt
//
// V2.0.5 用法（单 owner + daily_limit，对齐 zkvault_personal_v2.aleo setup_vault 公式）：
//   leo run compute_init_hash_v2 owner g1 g2 g3 daily_limit_usd salt
//
// 公式（V2.0.5 on-chain，main.leo:262）：
//   BHP256::hash_to_field([owner, g1, g2, g3, daily_limit_usd_amt as field, salt])

program hash_helper.aleo {
    @noupgrade
    constructor() {}

    // ============= V1.8 多 owner 模型 =============
    fn compute_init_hash(
        s1: address, s2: address, s3: address,
        g1: address, g2: address, g3: address,
        salt: field,
    ) -> field {
        return BHP256::hash_to_field([
            s1 as field, s2 as field, s3 as field,
            g1 as field, g2 as field, g3 as field,
            salt
        ]);
    }

    // ============= V2.0.5 单 owner + daily_limit 模型 =============
    fn compute_init_hash_v2(
        owner: address,
        g1: address, g2: address, g3: address,
        daily_limit_usd: u64,
        salt: field,
    ) -> field {
        return BHP256::hash_to_field([
            owner as field,
            g1 as field, g2 as field, g3 as field,
            daily_limit_usd as field,
            salt,
        ]);
    }
}
