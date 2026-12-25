import AustrianLawLean.Grundlagen.DatumJahre
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vergleichsrechnung (Golden Vectors) für Datum, Fristen und Fristende: Tabelle der Lean-Funktionen

Aufruf (aus `verify/check_golden.sh`): `lake env lean --run verify/golden/DatumJahre.lean > lean.tsv`. Das Programm gibt für ein
festes Raster von Eingaben die Ergebnisse der Lean-Funktionen als TSV aus (Spalten durch Tabulator, Datum als `JJJJ-MM-TT`).
`verify/golden/datum_ref.py` rechnet dieselbe Tabelle unabhängig aus den Rechenregeln des Gesetzes; `verify/check_golden.sh`
vergleicht beide Zeile für Zeile (Verfahren und Regeln: dort).

Die Zeilenarten (erste Spalte); die letzte Spalte ist jeweils das Ergebnis, die davor sind die Eingabe (der Schlüssel):

* `L  Jahr  schaltjahr  tageImFebruar`: Schaltjahrregel (`Datum.schaltjahr`, `Datum.tageImMonat`), Jahre 2000 bis 2500.
* `K  Start  wochentag  folgetag  vortag`: Wochentag (0 Montag bis 6 Sonntag), Folge- und Vortag für jeden Starttag.
* `T  Start  n  Ende`: Frist von `n` Tagen (`plusTage`), `n` 1 bis 14.
* `W  Start  n  Ende`: Frist von `n` Wochen (`plusTage d (7 * n)`), `n` 1 bis 8.
* `M  Start  n  Ende`: Frist von `n` Monaten (`plusMonate`), `n` 1 bis 14, 24, 48.
* `J  Start  n  Ende`: Frist von `n` Jahren (`plusJahre`), `n` 1 bis 5, 8, 10, 100.
* `S  k  Untergrenze  Obergrenze`: Schranken für die Länge einer Frist von `k` Jahren in Tagen (`jahreUntergrenze`, `jahreObergrenze`), für `k` 1 bis 16 und einige größere (bis 103).
* `O  Jahr  Ostersonntag`: Osterdatum (`ARG.Feiertage.osterTag`), Jahre 2000 bis 2500.
* `H  Jahr  Feiertage`: die Feiertage des § 7 Abs 2 ARG (`ARG.Feiertage.feiertage`), aufsteigend, durch `;` getrennt, Jahre 2000 bis 2200.
* `F  Tag  Regel  Ende`: Fristende eines rechnerischen Endes an einem Tag (`Fristende.Regel.ende`, Kalender `argKalender`) für die Regeln
  `abgb903`, `art5_kf_ja`, `art5_kf_nein` (Karfreitag als notifizierter Tag ja/nein), `art5_offen` (Notifikation offen: `Ende.offen`
  oder `Ende.am`), `avg33`, `bao108`, `zpo126`.

Gültig ist das Kalendermodul nur ab dem Jahr 2000, darum beginnen alle Raster dort. Keine Rechtsauskunft. Siehe README.
-/

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Zahl mit mindestens `w` Stellen, vorn mit Nullen aufgefüllt. -/
def nullen (w n : Nat) : String :=
  let s := toString n
  "".pushn '0' (w - s.length) ++ s

/-- Datum als `JJJJ-MM-TT`. -/
def iso (d : Datum) : String := s!"{nullen 4 d.jahr}-{nullen 2 d.monat}-{nullen 2 d.tag}"

/-- Tageszahl als Datum `JJJJ-MM-TT`. -/
def isoTag (t : Nat) : String := iso (Datum.ofTag t)

/-- Alle Kalendertage der Jahre `von` bis `bis` (je einschließlich), mit der Monatslänge aus `Datum.tageImMonat`
    (nicht aus `ofTag`, damit das Raster nicht von der Umkehrung abhängt). -/
def tage (von bis : Nat) : Array Datum := Id.run do
  let mut r : Array Datum := #[]
  for j in [von:bis + 1] do
    for m in [1:13] do
      for t in [1:Datum.tageImMonat j m + 1] do
        r := r.push ⟨j, m, t⟩
  return r

/-- Die Starttage der Fristen: 2000 bis 2005, dazu die Jahrhundertwenden 2100 (kein Schaltjahr) und 2400 (Schaltjahr). -/
def starts : Array Datum := tage 2000 2005 ++ tage 2096 2104 ++ tage 2396 2404

/-- Tage, an denen ein rechnerisches Fristende geprüft wird (alle Tage der Jahre 2000 bis 2030, dazu um 2100 und 2400). -/
def endTage : Array Datum := tage 2000 2030 ++ tage 2099 2101 ++ tage 2399 2401

/-- Das Ergebnis der Fristende-Rechnung als Text: ein Tag oder `offen:frueh/spaet`. -/
def endeText : Ende → String
  | .am t => isoTag t
  | .offen f s => "offen:" ++ isoTag f ++ "/" ++ isoTag s

/-- Das Fristende `r` bei der Annahme `w` zum Karfreitag, an dem Tag `d`. -/
def ende (r : Regel) (w : Wertung) (d : Datum) : String :=
  endeText (r.ende (argKalender w) d.toTag)

def main : IO Unit := do
  let out ← IO.getStdout
  let mut puffer : String := ""
  let spuelen (p : String) : IO String := do
    if p.length > 1000000 then
      out.putStr p
      return ""
    return p
  -- L: Schaltjahrregel
  for j in [2000:2501] do
    puffer := puffer ++ s!"L\t{j}\t{if Datum.schaltjahr j then 1 else 0}\t{Datum.tageImMonat j 2}\n"
  -- K: Wochentag, Folgetag, Vortag
  for d in starts do
    puffer := puffer ++ s!"K\t{iso d}\t{d.wochentag}\t{iso d.folgetag}\t{iso d.vortag}\n"
    puffer ← spuelen puffer
  -- T, W, M, J: Fristen
  for d in starts do
    let s := iso d
    for n in [1:15] do
      puffer := puffer ++ s!"T\t{s}\t{n}\t{iso (d.plusTage n)}\n"
    for n in [1:9] do
      puffer := puffer ++ s!"W\t{s}\t{n}\t{iso (d.plusTage (7 * n))}\n"
    for n in (List.range 14).map (· + 1) ++ [24, 48] do
      puffer := puffer ++ s!"M\t{s}\t{n}\t{iso (d.plusMonate n)}\n"
    for n in [1, 2, 3, 4, 5, 8, 10, 100] do
      puffer := puffer ++ s!"J\t{s}\t{n}\t{iso (d.plusJahre n)}\n"
    puffer ← spuelen puffer
  -- S: Schranken für Jahresfristen
  for k in (List.range 16).map (· + 1) ++ [20, 24, 25, 28, 32, 40, 50, 64, 75, 99, 100, 101, 102, 103] do
    puffer := puffer ++ s!"S\t{k}\t{Datum.jahreUntergrenze k}\t{Datum.jahreObergrenze k}\n"
  -- O, H: Ostern und Feiertage
  for j in [2000:2501] do
    puffer := puffer ++ s!"O\t{j}\t{isoTag (AustrianLawLean.ARG.Feiertage.osterTag j)}\n"
  for j in [2000:2201] do
    let fs := (AustrianLawLean.ARG.Feiertage.feiertage j).toArray.qsort (· < ·)
    puffer := puffer ++ s!"H\t{j}\t{";".intercalate (fs.toList.map isoTag)}\n"
  -- F: Fristende an freien Tagen
  for d in endTage do
    let s := iso d
    puffer := puffer ++ s!"F\t{s}\tabgb903\t{ende .abgb903 .nein d}\n"
    puffer := puffer ++ s!"F\t{s}\tart5_kf_ja\t{ende .art5 .ja d}\n"
    puffer := puffer ++ s!"F\t{s}\tart5_kf_nein\t{ende .art5 .nein d}\n"
    puffer := puffer ++ s!"F\t{s}\tart5_offen\t{ende .art5 .offen d}\n"
    puffer := puffer ++ s!"F\t{s}\tavg33\t{ende .avg33 .nein d}\n"
    puffer := puffer ++ s!"F\t{s}\tbao108\t{ende .bao108 .nein d}\n"
    puffer := puffer ++ s!"F\t{s}\tzpo126\t{ende .zpo126 .nein d}\n"
    puffer ← spuelen puffer
  out.putStr puffer
