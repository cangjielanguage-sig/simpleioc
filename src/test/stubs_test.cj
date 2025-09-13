package simpleioc.test

import std.random.*
import std.convert.*
import simpleioc.*

public interface ITestClass{}

public class TestBaseClass{
    public TestBaseClass(){}
    public func remove(){
        SimpleIoc.default.unregister(this)
    }
}

public class TestClass1 <: ITestClass{
    static var instancesCountNum:Int64 = 0
    public var identifier = { random:Random =>"${random.nextBits(32).format("x")}-${random.nextBits(16).format("x")}-${random.nextBits(16).format("x")}-${random.nextBits(16).format("x")}-${random.nextBits(48).format("x")}" }(Random())

    public TestClass1(){
        instancesCountNum++
    }
    static func reset(){
        instancesCountNum = 0
    }
    static func instancesCount(): Int64{
        return instancesCountNum
    }
}

public class TestClass2{
    public TestClass2(){}
}

public class TestClass3{
    public TestClass3(){}
}

public class TestClass5{
    public var _myProperty : ITestClass
    public var isMyPropertyNull = true

    public init(){
        _myProperty = TestClass1()
    }

    @Principal
    public init(myProperty: ITestClass){
        _myProperty = myProperty
        isMyPropertyNull = false
    }
}

public class TestClass6{
    public var _myProperty : ITestClass

    public init(){
        _myProperty = TestClass1()
    }

    public init(myProperty: ITestClass){
        _myProperty = myProperty
    }
}

public class TestClassForCreationTime  <: ITestClass{
    static var instancesCreatedNum: Int64 = 0

    public TestClassForCreationTime(){
        instancesCreatedNum++
    }

    static func reset(){
        instancesCreatedNum = 0
    }

    static func instancesCreated(){
        return instancesCreatedNum
    }
}
