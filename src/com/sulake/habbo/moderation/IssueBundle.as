package com.sulake.habbo.moderation
{
   import _SafePkg_2231._SafeCls_3400;
   import com.sulake.core.utils._SafeCls_481;
   
   public class IssueBundle
   {
      
      private var _SafeStr_4872:int;
      
      private var _issues:_SafeCls_481;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_9451:int = 0;
      
      private var _pickerName:String = "";
      
      private var _SafeStr_4673:int;
      
      private var _SafeStr_8776:int;
      
      private var _SafeStr_6555:int = 0;
      
      private var _SafeStr_8745:int = 0;
      
      private var _SafeStr_5814:_SafeCls_3400 = null;
      
      private var _highestPriorityIssue:_SafeCls_3400 = null;
      
      public function IssueBundle(param1:int, param2:_SafeCls_3400)
      {
         super();
         _SafeStr_4872 = param1;
         _issues = new _SafeCls_481();
         _SafeStr_4597 = param2.state;
         _SafeStr_9451 = param2.pickerUserId;
         _pickerName = param2.pickerUserName;
         _SafeStr_4673 = param2.reportedUserId;
         _SafeStr_8776 = param2.groupingId;
         addIssue(param2);
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get issues() : Array
      {
         return _issues.getValues();
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get pickerUserId() : int
      {
         return _SafeStr_9451;
      }
      
      public function get pickerName() : String
      {
         return _pickerName;
      }
      
      public function matches(param1:_SafeCls_3400, param2:Boolean = false) : Boolean
      {
         if(_SafeStr_8776 == 0 || param1.groupingId == 0)
         {
            return false;
         }
         if(_SafeStr_8776 != param1.groupingId || _SafeStr_4673 != param1.reportedUserId)
         {
            return false;
         }
         if(!param2)
         {
            if(state != param1.state)
            {
               return false;
            }
            if(pickerUserId != param1.pickerUserId)
            {
               return false;
            }
         }
         return true;
      }
      
      public function contains(param1:int) : Boolean
      {
         if(_issues == null)
         {
            return false;
         }
         return _issues.getKeys().indexOf(param1) > -1;
      }
      
      public function updateIssue(param1:_SafeCls_3400) : void
      {
         removeIssue(param1.issueId);
         addIssue(param1);
      }
      
      private function addIssue(param1:_SafeCls_3400) : void
      {
         _issues.add(param1.issueId,param1);
         _SafeStr_8745 = param1.issueAgeInMilliseconds;
         if(param1.message != null && param1.message != "")
         {
            _SafeStr_6555 = _SafeStr_6555 + 1;
         }
         if(_SafeStr_5814 == null || param1.issueAgeInMilliseconds > _SafeStr_5814.issueAgeInMilliseconds)
         {
            _SafeStr_5814 = param1;
         }
         _highestPriorityIssue = null;
         getHighestPriorityIssue();
      }
      
      public function removeIssue(param1:int) : _SafeCls_3400
      {
         var _loc2_:_SafeCls_3400 = _issues.remove(param1) as _SafeCls_3400;
         if(_loc2_ != null)
         {
            if(_loc2_.message != null && _loc2_.message != "")
            {
               _SafeStr_6555 = _SafeStr_6555 - 1;
            }
            if(_SafeStr_5814 == _loc2_)
            {
               _SafeStr_5814 = null;
            }
            if(_highestPriorityIssue == _loc2_)
            {
               _highestPriorityIssue = null;
            }
         }
         return _loc2_;
      }
      
      public function get highestPriority() : int
      {
         if(_highestPriorityIssue == null)
         {
            getHighestPriorityIssue();
         }
         if(_highestPriorityIssue != null)
         {
            return _highestPriorityIssue.priority;
         }
         return 0;
      }
      
      public function getHighestPriorityIssue() : _SafeCls_3400
      {
         var _loc3_:_SafeCls_3400 = null;
         var _loc4_:_SafeCls_3400 = null;
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_3400 = null;
         var _loc5_:Boolean = false;
         if(_highestPriorityIssue == null)
         {
            if(_issues == null || _issues.length < 1)
            {
               return null;
            }
            _loc2_ = 0;
            while(_loc2_ < _issues.length)
            {
               _loc1_ = _issues.getWithIndex(_loc2_);
               _loc5_ = _loc1_.reportedCategoryId > 0 && _loc1_.reportedCategoryId < 100;
               if(_loc5_)
               {
                  if(_loc4_ == null || _loc4_.priority > _loc1_.priority)
                  {
                     _loc4_ = _loc1_;
                  }
               }
               else if(_loc3_ == null || _loc3_.priority > _loc1_.priority)
               {
                  _loc3_ = _loc1_;
               }
               _loc2_++;
            }
            if(_loc4_ != null)
            {
               _highestPriorityIssue = _loc4_;
            }
            else
            {
               _highestPriorityIssue = _loc3_;
            }
         }
         return _highestPriorityIssue;
      }
      
      public function getIssueCount() : int
      {
         if(_issues == null)
         {
            return 0;
         }
         return _issues.length;
      }
      
      public function getIssueIds() : Array
      {
         if(_issues == null)
         {
            return [];
         }
         return _issues.getKeys();
      }
      
      public function get reportedUserId() : int
      {
         return _SafeStr_4673;
      }
      
      public function getMessageCount() : int
      {
         return _SafeStr_6555;
      }
      
      public function get issueAgeInMilliseconds() : int
      {
         return _SafeStr_8745;
      }
      
      public function getOpenTime(param1:int) : String
      {
         var _loc2_:* = null;
         var _loc3_:_SafeCls_3400 = _SafeStr_5814;
         if(_loc3_ == null)
         {
            for each(_loc2_ in _issues)
            {
               if(_loc3_ == null || _loc2_.issueAgeInMilliseconds > _loc3_.issueAgeInMilliseconds)
               {
                  _loc3_ = _loc2_;
               }
            }
            _SafeStr_5814 = _loc3_;
         }
         if(_loc3_ != null)
         {
            return _loc3_.getOpenTime(param1);
         }
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4673 = "_-F16"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5814 = "_-C1n"
 * @identifier _SafeStr_6555 = "_-k16"
 * @identifier _SafeStr_8745 = "_-8h"
 * @identifier _SafeStr_8776 = "_-31C"
 * @identifier _SafeStr_9451 = "_-A1c"
 */
