package com.sulake.core.utils.profiler
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.getTimer;
   
   public class ProfilerAgentTask implements _SafeCls_47
   {
      
      private var _name:String;
      
      private var _SafeStr_6753:uint;
      
      private var _SafeStr_6434:int;
      
      private var _SafeStr_8606:int;
      
      private var _SafeStr_7867:Number;
      
      private var _caption:String;
      
      private var _SafeStr_5444:Boolean;
      
      private var _disposed:Boolean = false;
      
      private var _children:Array;
      
      private var _startTime:uint;
      
      private var _SafeStr_6010:Boolean = false;
      
      public function ProfilerAgentTask(param1:String, param2:String = "")
      {
         super();
         _name = param1;
         _SafeStr_6753 = 0;
         _SafeStr_7867 = 0;
         _SafeStr_5444 = false;
         _children = [];
         _caption = param2;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
         }
      }
      
      public function start() : void
      {
         if(!_SafeStr_5444)
         {
            _startTime = getTimer();
            _SafeStr_5444 = true;
         }
      }
      
      public function stop() : void
      {
         if(_SafeStr_5444)
         {
            _SafeStr_8606 = getTimer() - _startTime;
            _SafeStr_6753 = _SafeStr_6753 + 1;
            _SafeStr_6434 += _SafeStr_8606;
            _SafeStr_7867 = _SafeStr_6434 / _SafeStr_6753;
            _SafeStr_5444 = false;
         }
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get rounds() : uint
      {
         return _SafeStr_6753;
      }
      
      public function get total() : int
      {
         return _SafeStr_6434;
      }
      
      public function get latest() : int
      {
         return _SafeStr_8606;
      }
      
      public function get average() : Number
      {
         return _SafeStr_7867;
      }
      
      public function get caption() : String
      {
         return _caption;
      }
      
      public function set caption(param1:String) : void
      {
         _caption = caption;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_5444;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get paused() : Boolean
      {
         return _SafeStr_6010;
      }
      
      public function set paused(param1:Boolean) : void
      {
         _SafeStr_6010 = param1;
      }
      
      public function get numSubTasks() : uint
      {
         return _children.length;
      }
      
      public function addSubTask(param1:ProfilerAgentTask) : void
      {
         if(getSubTaskByName(param1.name) != null)
         {
            throw new Error("Component profiler task with name \"" + param1.name + "\" already exists!");
         }
         _children.push(param1);
      }
      
      public function removeSubTask(param1:ProfilerAgentTask) : ProfilerAgentTask
      {
         var _loc2_:int = _children.indexOf(param1);
         if(_loc2_ > -1)
         {
            _children.splice(_loc2_,1);
         }
         return param1;
      }
      
      public function getSubTaskAt(param1:uint) : ProfilerAgentTask
      {
         return _children[param1] as ProfilerAgentTask;
      }
      
      public function getSubTaskByName(param1:String) : ProfilerAgentTask
      {
         var _loc2_:ProfilerAgentTask = null;
         var _loc3_:uint = _children.length;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = _children[_loc4_++] as ProfilerAgentTask;
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_6010 = "_-A1a"
 * @identifier _SafeStr_6434 = "_-p1x"
 * @identifier _SafeStr_6753 = "_-wy"
 * @identifier _SafeStr_7867 = "_-zZ"
 * @identifier _SafeStr_8606 = "_-S1m"
 */
