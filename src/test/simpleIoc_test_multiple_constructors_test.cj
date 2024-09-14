package simpleioc.test

import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.reflect.*
import simpleioc.*

@Test
public class SimpleIocTestMultipleOrPrivateConstructorsTest{
    // 1个
    @TestCase
    public func testBuildWithMultipleConstructors(){
        // OK
        var property = TestClass1()
        SimpleIoc.default.reset()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.registerDerived<ITestClass,TestClass1>(constructorInfo)
        SimpleIoc.default.register<TestClass5>()

        var instance1 = TestClass5()
        @Expect(instance1.isMyPropertyNull)

        var instance2 = SimpleIoc.default.getInstance<TestClass5>()
        @Expect(!instance2.isMyPropertyNull)
    }
}