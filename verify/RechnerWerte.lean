import AustrianLawLean

/-!
# Werte für den Test der Rechner auf der Startseite

Die drei Rechner der Startseite (`web/src/scripts/rechner/regeln.ts`) schreiben die Regeln aus den Lean-Dateien ab. Dieses
Programm rechnet dieselben Fälle mit den Lean-Definitionen und gibt sie als JSON aus; `web/test/rechner.test.ts` vergleicht.
Aufruf (in `verify/check_astro.sh`): `lake env lean --run verify/RechnerWerte.lean > rechner-werte.json`.

* `nationalrat`: je Zeile `ja` (0 bis 183) eine Zeichenkette über `nein` (0 bis 183 − ja), `1` wenn
  `BVG.Verfassungsgesetz.beschlossen (ja + nein) ja nein` gilt, sonst `0`.
* `wohnhaus`: bei 1680 Anteilen je Zeile `ja` (0 bis 1680 in Schritten von 5, wie die Anteile der Wohnungen) eine
  Zeichenkette über `nein` (ebenso), `b`, `g` oder `a` für `WEG.Beschluss.ergebnis`.
* `tarif`: `EStG.Tarif.steuerGenau tarif2026 (100 * x)` für jedes Einkommen `x` von 0 bis 120 000 Euro.
* `verkehr`: `verkehrsabsetzbetragCent betraege2026 true false (100 * x)` für dieselben `x`.
* `avab`: `100 * avabEuro betraege2026 k` für k = 0 bis 3; `fbp`: `fbpJahrCent false`.
* `steuer`: `steuerNachAbsetzbetraegen` für `x` in Schritten von 100 Euro, je Kinderzahl 0 bis 3, Alleinverdiener ja/nein und
  Arbeitnehmer ja/nein, als `[x, kinder, allein, arbeit, Steuer]`.
* `mandate`: Fälle des dritten Ermittlungsverfahrens, je `{p: [[Stimmen, Grundmandate, vorher, Bundeswahlvorschlag]], e}`
  mit `NRWO.DrittesVerfahren.ermittlung`: die ausgewählten Grenzfälle (4 Prozent knapp unter, genau auf und über,
  Grundmandat, Überhang, Los) und 1500 gewürfelte.
* `land`: Fälle eines Landeswahlkreises, `{m, p: [[Stimmen je Regionalwahlkreis, bundesweit]], e}` mit
  `NRWO.Landeswahlkreis.ermittlung`.
-/

open AustrianLawLean

def zeichen (b : Bool) (ja nein : Char) : Char := if b then ja else nein

/-- Kleiner Zufallsgenerator für die Fälle der Mandatsrechner (fester Startwert, also immer dieselben Fälle). -/
def wurf (z n : Nat) : Nat × Nat :=
  let z' := (z * 1103515245 + 12345) % 2147483648
  (z', (z' / 65536) % n)

def liste (l : List String) : String := "[" ++ ",".intercalate l ++ "]"

open NRWO.DrittesVerfahren in
def mandatFall (ps : List Partei) : String :=
  let p := liste (ps.map fun x => s!"[{x.stimmen},{x.grundmandate},{x.vorher},{x.bundeswahlvorschlag}]")
  let e := match ermittlung ps with
    | .unstimmig => "{\"art\":\"unstimmig\"}"
    | .keinePartei => "{\"art\":\"keinePartei\"}"
    | .losUeberAbs7 => "{\"art\":\"losUeberAbs7\"}"
    | .erschoepft => "{\"art\":\"erschoepft\"}"
    | .verteilt v => "{\"art\":\"verteilt\",\"mandate\":" ++ liste (v.mandate.map toString) ++
        ",\"los\":" ++ liste (v.los.map toString) ++ s!",\"losMandate\":{v.losMandate},\"teilnahme\":" ++
        liste (v.teilnahme.map toString) ++ s!",\"wahlzahl\":[{v.wahlzahl.1},{v.wahlzahl.2}],\"runden\":{v.runden}" ++ "}"
  "{\"p\":" ++ p ++ ",\"e\":" ++ e ++ "}"

open NRWO.DrittesVerfahren in
def mandatGrenzfaelle : List (List Partei) :=
  [ueberhangBeispiel, zweimalBeispiel, losBeispiel 1 1, losBeispiel 52 1, losBeispiel 52 52,
   [⟨100, 0, 0, true⟩, ⟨100, 0, 0, true⟩], [⟨600, 0, 0, true⟩, ⟨400, 3, 3, false⟩],
   [⟨9600, 0, 0, true⟩, ⟨400, 0, 0, true⟩], [⟨9601, 0, 0, true⟩, ⟨399, 0, 0, true⟩], [⟨9599, 0, 0, true⟩, ⟨401, 0, 0, true⟩],
   [⟨9700, 0, 0, true⟩, ⟨300, 1, 1, true⟩], [⟨9700, 0, 0, true⟩, ⟨300, 0, 0, true⟩],
   [⟨9800, 0, 0, true⟩, ⟨200, 0, 5, true⟩], [⟨500, 100, 100, true⟩, ⟨500, 100, 100, true⟩], [⟨500, 0, 0, false⟩], [],
   [⟨1290000, 30, 36, true⟩, ⟨1150000, 26, 32, true⟩, ⟨1030000, 24, 29, true⟩, ⟨420000, 6, 8, true⟩,
    ⟨395000, 4, 6, true⟩, ⟨150000, 0, 0, true⟩]]

open NRWO.DrittesVerfahren in
/-- Ein gewürfelter Fall: zwei bis sechs Parteien, teils gleich viele Stimmen, teils ohne Bundeswahlvorschlag, die Mandate
    aus den ersten Verfahren oft groß genug für einen Überhang. -/
def mandatWurf (start : Nat) : List Partei := Id.run do
  let (z0, n) := wurf (start * 7919 + 17) 5
  let mut z := z0
  let mut stimmen : Array Nat := #[]
  for i in [0:n + 2] do
    let (z1, art) := wurf z 8
    let (z2, s) := wurf z1 100000
    let (z3, klein) := wurf z2 500
    z := z3
    let wert := if art == 0 && i > 0 then stimmen[0]! else if art == 1 then klein else s + 1
    stimmen := stimmen.push wert
  let gesamt := stimmen.toList.sum
  let mut rest := 183
  let mut ps : Array Partei := #[]
  for i in [0:n + 2] do
    let (z1, g) := wurf z 3
    let (z2, v) := wurf z1 120
    let (z3, b) := wurf z2 8
    let (z4, schief) := wurf z3 25
    z := z4
    let s := stimmen[i]!
    let q := NRWO.Mandatsverteilung.ueberSperrklausel s gesamt g
    let gm := g
    let vor := if q then min (gm + (if v < 90 then v / 3 else v)) rest else 0
    let vor := if schief == 0 then v else vor
    rest := rest - min vor rest
    ps := ps.push ⟨s, if vor < gm then 0 else gm, vor, b != 0⟩
  return ps.toList

open NRWO.Landeswahlkreis in
def landFall (ps : List Partei) (m : Nat) : String :=
  let p := liste (ps.map fun x => "[" ++ liste (x.regional.map toString) ++ s!",{x.bundesweit}]")
  let e := match ermittlung ps m with
    | none => "null"
    | some r => "{\"wahlzahl\":" ++ toString r.wahlzahl ++ ",\"zeilen\":" ++ liste (r.zeilen.map fun z =>
        "{\"regional\":" ++ liste (z.regional.map toString) ++ s!",\"grundmandate\":{z.grundmandate},\"teilnahme\":{z.teilnahme},\"zweites\":{z.zweites}" ++ "}")
        ++ s!",\"restmandate\":{r.restmandate}" ++ "}"
  "{\"m\":" ++ toString m ++ ",\"p\":" ++ p ++ ",\"e\":" ++ e ++ "}"

open NRWO.Landeswahlkreis in
def landWurf (start : Nat) : List Partei × Nat := Id.run do
  let (z0, n) := wurf (start * 6007 + 5) 5
  let (z1, kreise) := wurf z0 5
  let (z2, m) := wurf z1 40
  let mut z := z2
  let mut ps : Array Partei := #[]
  for _ in [0:n + 1] do
    let mut r : Array Nat := #[]
    for _ in [0:kreise + 1] do
      let (z3, s) := wurf z 60000
      z := z3
      r := r.push s
    let (z4, b) := wurf z 3
    z := z4
    ps := ps.push ⟨r.toList, b != 0⟩
  return (ps.toList, m)

def mandatWerte : List String :=
  (mandatGrenzfaelle ++ (List.range 1500).map mandatWurf).map mandatFall

def landWerte : List String :=
  [landFall [⟨[3000, 2500], true⟩, ⟨[1500, 1000], true⟩, ⟨[500, 500], false⟩] 9, landFall [⟨[1001, 0], false⟩, ⟨[1000, 0], true⟩] 2,
    landFall [⟨[5], true⟩] 0] ++ (List.range 500).map fun i => let (ps, m) := landWurf i; landFall ps m

def main : IO Unit := do
  let out ← IO.getStdout
  out.putStr "{\"nationalrat\":["
  for j in [0:184] do
    let s := String.ofList ((List.range (184 - j)).map fun n =>
      zeichen (decide (BVG.Verfassungsgesetz.beschlossen (j + n) j n)) '1' '0')
    out.putStr s!"{if j > 0 then "," else ""}\"{s}\""
  out.putStr "],\"wohnhaus\":["
  for k in [0:337] do
    let j := 5 * k
    let s := String.ofList ((List.range (337 - k)).map fun m =>
      match WEG.Beschluss.ergebnis 1680 j (5 * m) with
      | .beschlossen => 'b' | .gericht => 'g' | .abgelehnt => 'a')
    out.putStr s!"{if k > 0 then "," else ""}\"{s}\""
  out.putStr "],\"tarif\":["
  for x in [0:120001] do
    out.putStr s!"{if x > 0 then "," else ""}{EStG.Tarif.steuerGenau EStG.Tarif.tarif2026 (100 * x)}"
  out.putStr "],\"verkehr\":["
  for x in [0:120001] do
    out.putStr s!"{if x > 0 then "," else ""}{EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2026 true false (100 * x)}"
  let avab := (List.range 4).map fun k => 100 * EStG.Absetzbetraege.avabEuro EStG.Absetzbetraege.betraege2026 k
  out.putStr s!"],\"avab\":{avab},\"fbp\":{EStG.Absetzbetraege.fbpJahrCent false},\"steuer\":["
  let mut erste := true
  for i in [0:1201] do
    let x := 100 * i
    for kinder in [0:4] do
      for allein in [false, true] do
        for arbeit in [false, true] do
          let ae := if allein && kinder > 0 then 100 * EStG.Absetzbetraege.avabEuro EStG.Absetzbetraege.betraege2026 kinder else 0
          let va := if arbeit then EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2026 true false (100 * x) else 0
          let s := EStG.Absetzbetraege.steuerNachAbsetzbetraegen
            (EStG.Tarif.steuerGenau EStG.Tarif.tarif2026 (100 * x) / 100) (kinder * EStG.Absetzbetraege.fbpJahrCent false) (ae + va)
          out.putStr s!"{if erste then "" else ","}[{x},{kinder},{allein},{arbeit},{s}]"
          erste := false
  out.putStr "],\"mandate\":["
  out.putStr (",".intercalate mandatWerte)
  out.putStr "],\"land\":["
  out.putStr (",".intercalate landWerte)
  out.putStrLn "]}"
