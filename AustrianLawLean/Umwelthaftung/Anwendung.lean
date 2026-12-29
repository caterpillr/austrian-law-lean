import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Umwelthaftung: zeitlicher Anwendungsbereich und Strafrahmen (Bgld. UHG und Stmk. UHG)

Gemeinsamer Kern der beiden Landesgesetze, die dieselbe Richtlinie 2004/35/EG umsetzen. Der Wortlaut der
Übergangsregel ist in beiden Gesetzen gleich; die Strafrahmen auch. Was sich unterscheidet (Tag des
Inkrafttretens, Gerichtsvorbehalt in den Strafbestimmungen), steht in den Modulen `BgldUHG/Anwendung.lean`
und `StmkUHG/Anwendung.lean`.

Quelle: RIS, Landesrecht Burgenland (Gesetzesnummer 20000761, Fassung vom 29. Dezember 2026) und Landesrecht
Steiermark (Gesetzesnummer 20000137, Fassung vom 29. Dezember 2026). CC BY 4.0.

Zitate (wörtlich aus der geltenden Fassung):
* Bgld. UHG § 16 Abs 2 (`LBG40020783`, Fassung seit 10. April 2019; in den Fassungen 2010, 2012 und 2014 wortgleich, siehe Geltungsbeginn):
  „Dieses Gesetz ist nicht anzuwenden 1. auf Schäden, die durch Emissionen, Ereignisse oder Vorfälle verursacht
  wurden, die vor dem Inkrafttreten dieses Gesetzes stattgefunden haben, 2. auf Schäden, die durch Emissionen,
  Ereignisse oder Vorfälle verursacht wurden, die nach dem Inkrafttreten dieses Gesetzes stattgefunden haben,
  sofern sie auf eine Tätigkeit zurückzuführen sind, die unzweifelhaft vor dem Inkrafttreten dieses Gesetzes
  beendet war, und 3. auf Schäden, wenn seit den schadensverursachenden Emissionen, Ereignissen oder Vorfällen
  mehr als 30 Jahre vergangen sind.“
* Stmk. UHG § 17 (`LST40002154`, seit 11. Februar 2010): gleichlautend, „Dieses Gesetz ist nicht anzuwenden: 1. auf
  Schäden, …“ mit denselben drei Ausschlüssen.
* Bgld. UHG § 14 Abs 1 bis 3 und Stmk. UHG § 15 Abs 1 bis 3: Geldstrafe bis zu 3 500 Euro (Abs 1), bis zu 15 000
  Euro (Abs 2) und bis zu 35 000 Euro (Abs 3). Die Beträge sind in beiden Gesetzen gleich und in den Fassungen 2012
  bzw. 2014 unverändert (Stmk. schreibt sie mit Punkt: „3.500“, „15.000“, „35.000“).
* Bgld. UHG § 14 Abs 4 und Stmk. UHG § 15 Abs 4 (Gerichtsvorbehalt): In beiden Gesetzen steht er in der Fassung
  2012 (`LBG40009889` bzw. `LST40002152`); im Stmk. UHG entfällt er mit der Novelle LGBl. Nr. 87/2013 zum 1. Jänner 2014.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Übergangsregel (Bgld. § 16 Abs 2, Stmk. § 17) lautet in den Fassungen 2010, 2012 und 2014 gleich (Bgld.: die
Fassungen `LBG40009891` und `LBG40015793` und die geltende; Stmk.: `LST40002154`, nur eine Fassung im RIS). Der
Prüftag (`pruefTag`) ist eine Eingabe. Lesart: „mehr als 30 Jahre vergangen“ misst bis zum Prüftag, nicht bis
zum Tag des Schadens; die Lesart steht nicht im Gesetz.

Die Strafbestimmung: Der Gerichtsvorbehalt steht im Bgld. UHG (§ 14 Abs 4) in allen Fassungen. Im Stmk. UHG stand er
bis zum 31. Dezember 2013 (§ 15 Abs 4); danach fehlt er im Gesetz. Ob der allgemeine Vorbehalt des § 22 Abs 1 VStG
trotzdem gilt, ist eine offene Lesart (siehe Befunde). Nach § 1 Abs 2 VStG richtet sich die Strafe nach dem Recht zur
Zeit der Tat, außer das Recht zur Zeit der Entscheidung ist in seiner Gesamtauswirkung günstiger. Die Tatzeit wirkt
im Modell nur im Stmk. UHG über den Vorbehalt bis 2013 (`StmkUHG.Anwendung.strafe`, Parameter `tat`); der Strafrahmen
bleibt gleich.

## Rechtsprechung

Keine Entscheidung zu § 16 Abs 2 Bgld. UHG oder zu § 17 Stmk. UHG und keine zu § 14 bzw. § 15 (Strafbestimmungen)
gefunden. Abgefragt bei Vwgh (Umwelthaftungsgesetz mit Umweltschaden, mit UHG und Burgenland bzw. Stmk.), Lvwg (ab
2010 und ab 2014) und Vfgh, Justiz nur Rechtssätze (Umwelthaftung mit Schadenersatz; ohne Treffer). Der VwGH
1Ra 2018/07/0453 (28. Mai 2020, ECLI:AT:VWGH:2020:RA2018070453.L00) betrifft Anordnungen nach § 5 Abs 4, §§ 6 und 7
des Stmk. UHG, nicht die Übergangsregel.

## Befunde

* Die 30-Jahre-Regel (Z 3) hat vor 2040 keine eigene Wirkung: Jede Emission vor dem Inkrafttreten fällt schon
  unter Z 1, und eine Emission ab dem Inkrafttreten 2010 ist vor dem 12. Jänner 2040 (Bgld.) bzw. dem 11. Februar
  2040 (Stmk.) noch keine 30 Jahre alt. Das zeigen die Grenzbeispiele der Module (12. und 13. Jänner 2040); die
  allgemeine Aussage folgt nur aus der Definition und ist nicht als Satz bewiesen.
* Die Übergangsregel und die Strafbeträge sind in den beiden Gesetzen gleich. Der Gerichtsvorbehalt gilt im
  Bgld. UHG weiter. Im Stmk. UHG galt er bis 2013 und entfiel mit der Novelle LGBl. Nr. 87/2013 (§ 19 Abs 1 Stmk.).
  Ob § 22 Abs 1 VStG (allgemeiner Gerichtsvorbehalt; „Soweit die Verwaltungsvorschriften nicht anderes bestimmen“)
  ihn ersetzt, ist offen; das Modell führt es als Eingabe (`strafeMitGericht`, Wert `offen`).

## Nicht modelliert

* § 2 und § 3 (Schadensbegriff, Ausnahmen für bewaffnete Konflikte und Naturereignisse, Atomhaftung): nur der
  zeitliche Teil wird gemessen.
* § 4 (Begriffe, Umweltschaden, Erheblichkeit nach Anhang 2 und 3 und 4), § 5 bis § 12 (Vermeidung, Sanierung,
  Kosten, Behörde, Umweltbeschwerde, Parteistellung): Verfahren und Pflichten ohne feste Frist; die Frist für
  die Parteierklärung in § 12 (zwei Wochen nach Veröffentlichung) ist nicht modelliert, weil das Verfahrensrecht
  des Landes den Verschiebungsrahmen vorgibt.
* Anhang 1 (Tätigkeiten): eine Liste mit Rechtsfolge; nicht als Daten abgebildet.
* Die Strafhöhe innerhalb des Rahmens (§ 19 VStG) und die Verjährung der Verwaltungsübertretung.
* Stmk. § 2 Abs 2: Bei einer nicht klar abgegrenzten Verschmutzung ist das Gesetz „nur dann anzuwenden, wenn ein ursächlicher Zusammenhang … festgestellt werden kann“. Das ist eine notwendige Bedingung, die im Modell als
  Eingabe fehlt; die Anwendbarkeit hier ist daher nur die zeitliche Frage nach § 17.
* Das Verhältnis zum Bundes-UHG (B-UHG), auf das beide Gesetze an einzelnen Stellen verweisen (etwa Bgld. § 5 Abs 7),
  ist nicht geprüft.
* Verfolgungsverjährung (§ 31 VStG; seit 1. Juli 2013 ein Jahr bis zur Verfolgungshandlung, drei Jahre bis zur
  Verjährung): gilt für die Verwaltungsübertretung, ist nicht modelliert, weil die Verfolgungshandlungen (§ 32 Abs 2 VStG)
  Tatsachen sind, die das Modell nicht kennt.
* § 22 Abs 2 VStG (mehrere Taten) und § 1 Abs 1 VStG (Strafbarkeit nur bei vorheriger Strafdrohung): nicht geprüft; die
  Strafbarkeit wird im Modell nicht als Frage gestellt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Umwelthaftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Sachverhalt für die zeitliche Anwendung. Tatsachen sind Pflichtfelder; die Wertung hat keine Voreinstellung. -/
structure Zeitfall where
  /-- Tag der schadensverursachenden Emission, des Ereignisses oder des Vorfalls. -/
  emission : Datum
  /-- Tag, an dem die Tätigkeit beendet wurde, auf die der Schaden zurückgeht. `none` heißt: keine Angabe. -/
  taetigkeitEnde : Option Datum
  /-- Ist die Beendigung vor dem Inkrafttreten unzweifelhaft? Eine Wertung, ohne Voreinstellung. -/
  unzweifelhaft : Wertung
  /-- Tag der Prüfung (Lesart, siehe Geltungsbeginn): Maßstab für „mehr als 30 Jahre vergangen“. -/
  pruefTag : Datum

/-- Ausgang der zeitlichen Prüfung. Der Ausschluss-Grund steht fest oder ist offen. -/
inductive Anwendung where
  /-- § 16 Abs 2 Z 1 bzw. § 17 Z 1: die Emission liegt vor dem Inkrafttreten. -/
  | nichtVorInkraft
  /-- § 16 Abs 2 Z 2 bzw. § 17 Z 2: nach dem Inkrafttreten, aber die Tätigkeit war unzweifelhaft vorher beendet. -/
  | nichtTaetigkeitVorInkraftBeendet
  /-- § 16 Abs 2 Z 3 bzw. § 17 Z 3: seit der Emission sind mehr als 30 Jahre vergangen. -/
  | nichtNach30Jahren
  /-- Keiner der drei Ausschlüsse trifft zu. -/
  | anwendbar
  /-- Kein Ausschluss steht fest, Z 2 ist noch offen (Beendigung oder Unzweifelhaftigkeit nicht geklärt). -/
  | offen
  deriving DecidableEq, Repr

namespace Anwendung

/-- Die Antwort „ist das Gesetz anwendbar?“ als Wertung: `ja` nur bei `anwendbar`, `nein` bei jedem Ausschluss,
    sonst `offen`. Feststehende Ausschlüsse gehen vor einer offenen Wertung. -/
def wertung : Anwendung → Wertung
  | nichtVorInkraft => .nein
  | nichtTaetigkeitVorInkraftBeendet => .nein
  | nichtNach30Jahren => .nein
  | anwendbar => .ja
  | offen => .offen

end Anwendung

/-- Z 2 als Wertung: Die Tätigkeit war unzweifelhaft vor dem Inkrafttreten `k` beendet.
    Endete sie am Tag `k` oder später, ist Z 2 ausgeschlossen (`nein`). Fehlt die Angabe, ist es `offen`, außer die
    Wertung sagt `nein`: dann scheidet Z 2 ohne Datum aus. -/
def taetigkeitVorInkraftBeendet (k : Datum) (f : Zeitfall) : Wertung :=
  match f.taetigkeitEnde with
  | none => match f.unzweifelhaft with
    | .nein => .nein
    | _ => .offen
  | some e => if Datum.lt e k then f.unzweifelhaft else .nein

/-- § 16 Abs 2 Bgld. UHG bzw. § 17 Stmk. UHG: Anwendbarkeit bei Inkrafttreten am Tag `k`.
    Z 1 (Emission vor `k`) und Z 3 (mehr als 30 Jahre seit der Emission bis zum Prüftag) stehen fest und gehen
    vor der offenen Z 2. Die Grenzen sind: Emission am Tag `k` gilt als „nach dem Inkrafttreten“; „mehr als 30
    Jahre“ heißt, dass der Prüftag nach dem Tag liegt, an dem 30 Jahre vergangen sind. -/
def anwendung (k : Datum) (f : Zeitfall) : Anwendung :=
  if Datum.lt f.emission k then .nichtVorInkraft
  else if Datum.lt (Datum.plusJahre f.emission 30) f.pruefTag then .nichtNach30Jahren
  else match taetigkeitVorInkraftBeendet k f with
    | .ja => .nichtTaetigkeitVorInkraftBeendet
    | .nein => .anwendbar
    | .offen => .offen

/-- Die Pflichten, für deren Verletzung die Strafbestimmung eine Obergrenze setzt. -/
inductive Pflicht where
  /-- § 14 Abs 1 Z 1 bzw. § 15 Abs 1: Verständigung nach § 5 Abs 2 oder § 6 Abs 1 Z 1, nicht oder nicht unverzüglich. -/
  | verstaendigung
  /-- § 14 Abs 1 Z 2 Bgld. UHG: Duldungspflichten nach § 5 Abs 5, § 6 Abs 4 oder § 7 Abs 4. Der Stmk. UHG hat dafür keine Strafdrohung. -/
  | duldung
  /-- § 14 Abs 2 bzw. § 15 Abs 2: Auskünfte nach § 5 Abs 3 oder § 6 Abs 2, Behinderung von Kontrollen. -/
  | auskunft
  /-- § 14 Abs 3 Z 1 bzw. § 15 Abs 3 Z 1: Vermeidungsmaßnahmen nach § 5 Abs 1. -/
  | vermeidung
  /-- § 14 Abs 3 Z 2 bzw. § 15 Abs 3 Z 2: Vorkehrungen nach § 6 Abs 1 Z 2. -/
  | vorkehrung
  /-- § 14 Abs 3 Z 3 bzw. § 15 Abs 3 Z 3: Sanierungsmaßnahmen nach § 6 Abs 1 Z 3 und § 7 Abs 1 ermitteln und anzeigen. -/
  | sanierungsanzeige
  /-- § 14 Abs 3 Z 4 bzw. § 15 Abs 3 Z 4: Sanierungsmaßnahmen nach § 6 Abs 1 Z 3 und § 7 ergreifen. -/
  | sanierung
  deriving DecidableEq, Repr

/-- Obergrenze der Geldstrafe in Euro für die Pflicht (`bis zu`). Gleich in Bgld. UHG und Stmk. UHG (Fassung ab 2014). -/
def hoechstbetrag : Pflicht → Nat
  | .verstaendigung => 3500
  | .duldung => 3500
  | .auskunft => 15000
  | .vermeidung => 35000
  | .vorkehrung => 35000
  | .sanierungsanzeige => 35000
  | .sanierung => 35000

/-- Ergebnis der Strafbarkeit nach diesem Gesetz. -/
inductive Strafe where
  /-- Das Gesetz ist nach § 16 Abs 2 bzw. § 17 nicht anzuwenden, daher gibt es keine Strafe nach diesem Gesetz. -/
  | keineNachDiesemGesetz
  /-- Die Tat erfüllt den Tatbestand einer gerichtlich strafbaren Handlung und der Vorbehalt gilt (Bgld. UHG § 14 Abs 4). -/
  | keineGerichtsvorbehalt
  /-- Verwaltungsübertretung mit Geldstrafe bis zu diesem Betrag (Euro). -/
  | bisZu (betrag : Nat)
  /-- Anwendbarkeit oder Gerichtsvorbehalt nicht entschieden. -/
  | offen
  /-- Stmk. UHG: die Pflicht ist in diesem Gesetz nicht mit einer Strafe bedroht (Duldung, § 15 Abs 1 bis 3 erfasst sie
      nicht). Das ist keine Verneinung der Strafbarkeit, sondern „nicht geregelt“: die Antwort bleibt offen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

namespace Strafe

/-- Die Antwort, ob die Handlung nach diesem Gesetz strafbar ist, als Wertung. -/
def wertung : Strafe → Wertung
  | keineNachDiesemGesetz => .nein
  | keineGerichtsvorbehalt => .nein
  | bisZu _ => .ja
  | offen => .offen
  | nichtGeregelt => .offen

end Strafe

/-- Strafrahmen ohne Gerichtsvorbehalt (Stmk. UHG): Feststehende Nichtanwendung geht vor. -/
def strafeAllgemein (a : Anwendung) (p : Pflicht) : Strafe :=
  match a.wertung with
  | .nein => .keineNachDiesemGesetz
  | .ja => .bisZu (hoechstbetrag p)
  | .offen => .offen

/-- Strafrahmen mit Gerichtsvorbehalt (Bgld. UHG § 14 Abs 4; `gericht` ist die Tatfrage „gerichtlich strafbar“). Ein feststehender Gerichtsvorbehalt gilt auch
    dann, wenn die Anwendbarkeit offen ist: Eine Strafe nach diesem Gesetz gibt es dann in keinem Fall. -/
def strafeMitGericht (a : Anwendung) (p : Pflicht) (gericht : Wertung) : Strafe :=
  match a.wertung, gericht with
  | .nein, _ => .keineNachDiesemGesetz
  | _, .ja => .keineGerichtsvorbehalt
  | .ja, .nein => .bisZu (hoechstbetrag p)
  | _, _ => .offen

/-! ## Beispiele und Grenzen (gemeinsam) -/

-- Inkrafttreten zum Test: 12. Jänner 2010 (Bgld.), Prüftag 29. Dezember 2026.
private def k0 : Datum := ⟨2010, 1, 12⟩
private def p0 : Datum := ⟨2026, 12, 29⟩

/-- Emission einen Tag vor dem Inkrafttreten: Z 1, keine Frage nach der Tätigkeit. -/
example : anwendung k0 ⟨⟨2010, 1, 11⟩, none, .offen, p0⟩ = .nichtVorInkraft := by decide

/-- Ein Tätigkeitsende ohne Datum, aber mit „nicht unzweifelhaft“: Z 2 scheidet aus, das Gesetz bleibt anwendbar. -/
example : anwendung k0 ⟨⟨2015, 6, 1⟩, none, .nein, p0⟩ = .anwendbar := by decide

/-- Emission am Tag des Inkrafttreten: noch nicht Z 1 (Grenze). -/
example : anwendung k0 ⟨⟨2010, 1, 12⟩, none, .offen, p0⟩ = .offen := by decide

/-- Z 2 nur mit unzweifelhafter Beendigung vor dem Inkrafttreten. -/
example : anwendung k0 ⟨⟨2015, 6, 1⟩, some ⟨2009, 12, 31⟩, .ja, p0⟩ = .nichtTaetigkeitVorInkraftBeendet := by decide

/-- Tätigkeit beendet, aber nicht unzweifelhaft: Z 2 greift nicht, das Gesetz gilt. -/
example : anwendung k0 ⟨⟨2015, 6, 1⟩, some ⟨2009, 12, 31⟩, .nein, p0⟩ = .anwendbar := by decide

/-- Tätigkeit am Tag des Inkrafttreten oder später beendet: Z 2 ist ausgeschlossen. -/
example : anwendung k0 ⟨⟨2015, 6, 1⟩, some ⟨2010, 1, 12⟩, .ja, p0⟩ = .anwendbar := by decide

/-- Z 3 erst nach 30 Jahren ab der Emission: Am 12. Jänner 2040 ist der Ablauf noch nicht überschritten,
    am 13. Jänner 2040 schon (Grenze). -/
example : anwendung k0 ⟨⟨2010, 1, 12⟩, none, .offen, ⟨2040, 1, 12⟩⟩ = .offen := by decide
example : anwendung k0 ⟨⟨2010, 1, 12⟩, none, .offen, ⟨2040, 1, 13⟩⟩ = .nichtNach30Jahren := by decide

/-- Feststehender Ausschluss schlägt eine offene Tätigkeitsfrage. -/
example : anwendung k0 ⟨⟨2009, 6, 1⟩, none, .offen, p0⟩ = .nichtVorInkraft := by decide

/-- Die Antwort ist `nein` bei jedem Ausschluss, `ja` nur bei anwendbar, sonst offen. -/
example : (Anwendung.anwendbar).wertung = .ja := by decide
example : (Anwendung.offen).wertung = .offen := by decide
example : (Anwendung.nichtVorInkraft).wertung = .nein := by decide

/-- Der Strafrahmen folgt dem Gesetz: bei Nichtanwendung gibt es keine Strafe. -/
example : strafeAllgemein .nichtVorInkraft .auskunft = .keineNachDiesemGesetz := by decide
example : strafeAllgemein .anwendbar .auskunft = .bisZu 15000 := by decide
example : strafeAllgemein .offen .sanierung = .offen := by decide

/-- Gerichtsvorbehalt wirkt auch bei offener Anwendbarkeit, nicht aber gegen einen feststehenden Ausschluss. -/
example : strafeMitGericht .offen .vermeidung .ja = .keineGerichtsvorbehalt := by decide
example : strafeMitGericht .nichtNach30Jahren .vermeidung .ja = .keineNachDiesemGesetz := by decide
example : strafeMitGericht .anwendbar .duldung .nein = .bisZu 3500 := by decide

/-- Grenzen der Geldstrafen: die Obergrenzen der drei Stufen. -/
theorem hoechstbetrag_stufen :
    hoechstbetrag .verstaendigung = 3500 ∧ hoechstbetrag .auskunft = 15000 ∧ hoechstbetrag .sanierung = 35000 := by
  decide

/-- Ausgewiesen (entfaltet nur die Definition): Bei anwendbarem Gesetz ist die Strafe die Obergrenze der Stufe der
    Pflicht; der Satz bindet den Strafrahmen an die Tabelle `hoechstbetrag`. Er beweist nicht, dass jede Strafe niedriger ist. -/
theorem strafe_anwendbar_eq :
    ∀ p : Pflicht, strafeAllgemein .anwendbar p = .bisZu (hoechstbetrag p) := by
  intro p
  rfl

end AustrianLawLean.Umwelthaftung
