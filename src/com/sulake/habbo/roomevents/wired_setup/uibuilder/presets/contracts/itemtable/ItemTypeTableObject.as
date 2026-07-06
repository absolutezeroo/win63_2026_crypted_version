package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.itemtable
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class ItemTypeTableObject implements ITableObject
   {
      
      private var _chestItemType:ChestItemType;
      
      private var _localizedName:String;
      
      private var _SafeStr_10206:String;
      
      private var _displayCode:String;
      
      public function ItemTypeTableObject(param1:ChestItemType, param2:String, param3:String)
      {
         super();
         this._chestItemType = param1;
         this._localizedName = param2;
         this._displayCode = param3;
         this._SafeStr_10206 = param2.toLowerCase();
      }
      
      public function get identifier() : String
      {
         return (_chestItemType.isWallItem ? "1-" : "0-") + _displayCode;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case "furni_name":
               return new TableCell(TableCell._SafeStr_4589,_localizedName,false,true);
            case "furni_code":
               return new TableCell(TableCell._SafeStr_4589,_displayCode,false,true);
            case "furni_type":
               _loc2_ = _chestItemType.isWallItem ? "${inventory.filter.placement.wall}" : "${inventory.filter.placement.floor}";
               return new TableCell(TableCell._SafeStr_4589,_loc2_);
            default:
               return null;
         }
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return false;
      }
      
      public function get chestItemType() : ChestItemType
      {
         return _chestItemType;
      }
      
      public function get localizedName() : String
      {
         return _localizedName;
      }
      
      public function get displayCode() : String
      {
         return _displayCode;
      }
      
      public function matchesSubstring(param1:String) : Boolean
      {
         return _SafeStr_10206.indexOf(param1) != -1 || _displayCode.indexOf(param1) != -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_10206 = "_-S1M"
 */
