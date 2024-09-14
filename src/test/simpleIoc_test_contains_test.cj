package simpleioc.test

import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*
import std.reflect.*
import simpleioc.*

@Test
public class SimpleIocTestContainsTest{
    // 4个
    @TestCase
    public func testContainsClass(){
        // OK
        SimpleIoc.default.reset()

        SimpleIoc.default.register<TestClass1>()
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>())

        SimpleIoc.default.getInstance<TestClass1>()
        @Expect(SimpleIoc.default.containsCreated<TestClass1>())
    }

    @TestCase
    public func testContainsInstance(){
        // OK
        SimpleIoc.default.reset()

        let key1:String = "my key"
        var instacne = TestClass1()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo,key1)
        SimpleIoc.default.register<TestClass2>()

        @Expect(!SimpleIoc.default.containsCreated<TestClass1>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>(key1))
        @Expect(!SimpleIoc.default.containsCreated<TestClass2>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass3>())

        SimpleIoc.default.getInstance<TestClass1>(key1)
        @Expect(SimpleIoc.default.containsCreated<TestClass1>())
        @Expect(SimpleIoc.default.containsCreated<TestClass1>(key1))
        @Expect(!SimpleIoc.default.containsCreated<TestClass2>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass3>())

        SimpleIoc.default.getInstance<TestClass2>()
        @Expect(SimpleIoc.default.containsCreated<TestClass1>())
        @Expect(SimpleIoc.default.containsCreated<TestClass1>(key1))
        @Expect(SimpleIoc.default.containsCreated<TestClass2>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass3>())
    }

    @TestCase
    public func testContainsInstanceForKey(){
        // OK
        SimpleIoc.default.reset()

        let key1:String = "my key"
        let key2:String = "my key2"
        var instacne = TestClass1()

        var classType: ClassTypeInfo = (TypeInfo.of<TestClass1>() as ClassTypeInfo).getOrThrow()
        var constructorInfo: ConstructorInfo = classType.constructors.toArray()[0]
        SimpleIoc.default.register<TestClass1>(constructorInfo,key1)
        SimpleIoc.default.register<TestClass2>()

        @Expect(!SimpleIoc.default.containsCreated<TestClass1>())
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>(key1))
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>(key2))

        SimpleIoc.default.getInstance<TestClass1>(key1)
        @Expect(SimpleIoc.default.containsCreated<TestClass1>())
        @Expect(SimpleIoc.default.containsCreated<TestClass1>(key1))
        @Expect(!SimpleIoc.default.containsCreated<TestClass1>(key2))
        @Expect(!SimpleIoc.default.containsCreated<TestClass2>(key1))
        @Expect(!SimpleIoc.default.containsCreated<TestClass3>(key1))
    }

    @TestCase
    public func testContainsInstanceAfterUnregister(){
        // OK
        SimpleIoc.default.reset()
        SimpleIoc.default.register<TestBaseClass>(true)

        @Expect(SimpleIoc.default.isRegistered<TestBaseClass>())
        @Expect(SimpleIoc.default.containsCreated<TestBaseClass>())

        var instance = SimpleIoc.default.getInstance<TestBaseClass>()
        instance.remove()
        
        @Expect(SimpleIoc.default.isRegistered<TestBaseClass>())
        @Expect(!SimpleIoc.default.containsCreated<TestBaseClass>())
    }
}