// The 'test_hash_helper' test program.
import hash_helper.aleo;
program test_hash_helper.aleo {
    @test
    @should_fail
    fn test_main_fails() {
        let result: u32 = hash_helper.aleo::main(2u32, 3u32);
        assert_eq(result, 3u32);
    }

    @noupgrade
    constructor() {}
}
