# Door Speed Fix

* About:
  * Fixes slower door opening/closing when tickrate is above 60.
  * Root-cause fix: unlike methods that modify `m_flSpeed`, it avoids the door stutter where the door moves for one frame and pauses for the next, while still allowing `m_flSpeed` to be configured freely.

* Applicable to:
  * L4D1
  * L4D2

* Example:
  * 30 Tickrate:
  <br/>Original (0.45s)
  <br/>![30Tick-Original](image/30tick-original.gif)
  * 100 Tickrate:
  <br/>Before (0.75s)
  <br/>![100Tick-Before](image/100tick-before.gif)
  <br/>After (0.45s)
  <br/>![100Tick-After](image/100tick-after.gif)
  * 128 Tickrate:
  <br/>Before (0.96s)
  <br/>![128Tick-Before](image/128tick-before.gif)
  <br/>After (0.45s)
  <br/>![128Tick-After](image/128tick-after.gif)

* Installation:
  1. Put the l4d_doorspeed_fix.txt in your servers \addons\sourcemod\gamedata\ folder.
  2. Put the l4d_doorspeed_fix.smx in your servers \addons\sourcemod\plugins\ folder.
