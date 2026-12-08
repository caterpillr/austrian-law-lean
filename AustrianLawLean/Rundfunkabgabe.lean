import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.BgldKFBG.Kulturfoerderungsbeitrag

/-!
# Landesabgaben zum ORF-Beitrag nach Bundesland

Zum ORF-Beitrag (Bund) können die Länder eine eigene Abgabe erheben, die an die Rundfunkgebühr bzw. den
ORF-Beitrag anknüpft. In **dieser Funktion** ist nur **Burgenland** ausgeführt (Burgenländisches
Kulturförderungsbeitragsgesetz 2024, Modul `BgldKFBG`: 30 % des ORF-Beitrags). Für die übrigen acht Länder
antwortet die Funktion mit `none`. **Berichtigung (AP 128a):** Auch **Kärnten** (Förderbeitrag für den Musikschulaufwand, 30 vH),
die **Steiermark** (Kultur- und Sportförderungsabgabe, 4,70 Euro je ORF-Beitrag) und **Tirol** (Kulturförderungsabgabe, 20 v. H.) erheben
solche Abgaben; sie sind in `LandesAbg.Sonderabgaben` (`orfLandesabgabe`) modelliert und hier nur nicht übernommen.

**Ehrlichkeit:** `none` heißt „das Modell weiß es nicht“, nicht „gibt es nicht“. Die RIS-Abfrage am 4. Dezember 2026
(Titelsuche „Rundfunk“, „Rundfunkabgabe“, „ORF-Beitrag“ und „Kulturförderung“) fand das burgenländische Gesetz und das **Salzburger Rundfunkabgabegesetz**
(die Gesetze in Kärnten, der Steiermark und Tirol, die an den ORF-Beitrag anknüpfen, haben andere Titel (Landesmusikschul-Förderbeitrag, Kultur- und Sportförderungsabgabe,
Kulturförderungsabgabe) und wurden erst später gefunden) (Gesetzesnummer 20000046,
„Landes-Rundfunkabgabe“, `LSB40001037` für § 1: „Das Land erhebt von Personen, die nach dem
Rundfunkgebührengesetz abgabepflichtig sind, eine Landes-Rundfunkabgabe als ausschließliche
Landesabgabe.“, Beträge in § 2 `LSB40015637`). Dieses Gesetz knüpft an das Rundfunkgebührengesetz (RGG) an,
das für den ORF-Beitrag nicht mehr gilt; ob und wie die Salzburger Abgabe seither weiter erhoben wird, sagt
der Gesetzestext nicht. Daher ist Salzburg hier `none`, und die Beträge des Gesetzes werden nicht als
heutige Abgabe ausgegeben.

## Befunde

* **Nur das Burgenland ist in dieser Funktion ausgeführt (`nur_burgenland`):** Für jedes andere Land antwortet sie
  mit `none`; Kärnten, Steiermark und Tirol stehen in `LandesAbg.Sonderabgaben`.
* **Burgenland: 19,90 Euro (`burgenland_gesamt`):** Ein Haushalt mit Hauptwohnsitz im Burgenland zahlt im
  Modell 15,30 Euro ORF-Beitrag und 4,60 Euro Kulturförderungsbeitrag.
* **Befreiung wirkt auf die Landesabgabe (`befreit_keine_landesabgabe`):** Ist der ORF-Beitrag null
  (Befreiung), ist auch die Landesabgabe null (§ 2 Abs 2 KFBG).

## Nicht modelliert

In dieser Funktion Kärnten, Niederösterreich, Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg und Wien
(Kärnten, Steiermark und Tirol siehe `LandesAbg.Sonderabgaben`); alles, was die Moduldateien als nicht modelliert nennen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Rundfunkabgabe

open Grundlagen

/-- Kulturförderungsbeitrag bzw. Landes-Rundfunkabgabe im privaten Bereich je Monat in Cent bei einem
    ORF-Beitrag von `orfBeitrag` Cent: Burgenland (§ 3 KFBG: 30 %, gerundet auf zehn Cent); sonst `none`. -/
def landesabgabePrivatMonat (land : Bundesland) (orfBeitrag : Nat) : Option Nat :=
  match land with
  | .burgenland => some (BgldKFBG.Kulturfoerderungsbeitrag.privatMonat orfBeitrag)
  | _ => none

/-- ORF-Beitrag und Landesabgabe zusammen je Monat in Cent im privaten Bereich: Burgenland; sonst `none`. -/
def gesamtPrivatMonat (land : Bundesland) (orfBeitrag : Nat) : Option Nat :=
  (landesabgabePrivatMonat land orfBeitrag).map (orfBeitrag + ·)

/-- Befund: Nur das Burgenland ist ausgeführt, in jedem anderen Land antwortet das Modell mit `none`. -/
theorem nur_burgenland (land : Bundesland) (b : Nat) :
    (landesabgabePrivatMonat land b).isSome = true → land = .burgenland := by
  cases land <;> simp [landesabgabePrivatMonat]

/-- Befund: Ein Haushalt im Burgenland zahlt 15,30 Euro ORF-Beitrag und 4,60 Euro Kulturförderungsbeitrag,
    zusammen 19,90 Euro. -/
theorem burgenland_gesamt :
    gesamtPrivatMonat .burgenland ORFBeitrG.Beitragspflicht.beitragMonat = some 1990 := by
  decide

/-- Befund: Ist der ORF-Beitrag null (keine Pflicht oder Befreiung), ist auch die Landesabgabe null. -/
theorem befreit_keine_landesabgabe : landesabgabePrivatMonat .burgenland 0 = some 0 := by decide

/-- Beispiel: Wien und Salzburg liefern `none`, nicht „keine Abgabe“. -/
theorem beispiel_nicht_modelliert :
    landesabgabePrivatMonat .wien 1530 = none ∧ landesabgabePrivatMonat .salzburg 1530 = none := by
  decide

end AustrianLawLean.Rundfunkabgabe
