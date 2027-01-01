import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Geodateninfrastruktur der Länder: Regeln, die Oberösterreich, Tirol und Vorarlberg gemeinsam haben

Keine Rechtsauskunft. Siehe README.

Gesetze (Landesrecht, Fassung in Kraft am 1. Jänner 2027, RIS-Abruf am 31. Dezember 2026, Texte im `.ris-cache/`):
* Oö. Geodateninfrastrukturgesetz, Gesetzesnummer 20000623 (§ 2 Abs 1 bis 5 ab 1. 9. 2025 in der Fassung des Gesamttexts);
* Tiroler Geodateninfrastrukturgesetz, Gesetzesnummer 20000437 (§ 8 und § 10 ab 1. 1. 2020);
* Landes-Geodateninfrastrukturgesetz Vorarlberg, Gesetzesnummer 20000089 (§ 5 ab 14. 9. 2021, § 9 und § 11 ab 18. 7. 2018, § 10 ab 14. 9. 2021).

Hier steht, was die Gesetze gleich regeln. Die Unterschiede stehen in den Modulen `OoeGeoDIG`, `TirGeoDIG` und `VlbgGeoDIG`:

* **Deckel für Entgelte** (Oö § 9 Abs 3 und § 10 Abs 4, Tirol § 9 Abs 3 und § 10 Abs 4, Vorarlberg § 11 Abs 3). Das Gesetz sagt
  ‚Kosten zuzüglich einer angemessenen Gewinnspanne‘ bzw. ‚notwendiges Minimum zuzüglich einer angemessenen Gewinnspanne‘ (Oö und Tirol § 10 Abs 4, Vorarlberg § 11 Abs 3 mit ‚angemessener Rendite‘).
  Die Spanne ist eine Wertung, die das Gesetz nicht beziffert: Sie ist Eingabe, in Cent. Die Gesamtsumme wird ganzzahlig verglichen, ohne Rundung.
* **Grenzkostendeckel** (nur Vorarlberg § 10 Abs 3): ein Entgelt für einen Download ist auf die Grenzkosten des Dokuments beschränkt.
  Das ist eine andere Regel als der Gesamtdeckel (Lesart des Modells: der Betrag gilt je Dokument, das Gesetz sagt „dieses Entgelt“).
* **Zeitraum der Interoperabilität** (Oö § 5 Abs 2, Tirol § 5 Abs 3, Vorarlberg § 18 Abs 2): zwei Jahre für neu gesammelte oder weitgehend umstrukturierte
  Geodatensätze, sieben Jahre für die übrigen in Verwendung stehenden, jeweils nach Erlassung der Durchführungsbestimmungen.
  Das Modell gibt nur die Dauer in Monaten (24 oder 84). Den Tag der Erlassung und das Fristende rechnet es nicht.
* **Nutzung durch öffentliche Stellen** (Oö § 10 Abs 2, Tirol § 10 Abs 2, Vorarlberg § 11 Abs 2): ausgeschlossen, wenn laufende Gerichtsverfahren,
  die öffentliche Sicherheit, die Landesverteidigung oder die internationalen Beziehungen gefährdet würden, oder (Personenbezug) die Vertraulichkeit
  personenbezogener Daten verletzt würde (Oö und Tirol: ‚schutzwürdiges‘ Geheimhaltungsinteresse). Vorarlberg verlangt ‚nachteilige Auswirkungen‘
  und beim Personenbezug ein ‚überwiegendes‘ Geheimhaltungsinteresse; die Eingabe `ja` meint jeweils die Schwelle des eigenen Gesetzes.
* **Gründe der Beschränkung für die Abs 1** (Oö § 8 Abs 1, Tirol § 8 Abs 1, Vorarlberg § 9 Abs 1): öffentliche Sicherheit, Landesverteidigung,
  internationale Beziehungen. Bei Suchdiensten gilt nur dies.

## Geltungsbeginn

Fassung ab 1. Jänner 2027 (Oö § 20 und Tirol § 17: Inkrafttreten mit Ablauf des Tages der Kundmachung; die Kundmachungstage selbst sind
nicht im Modell). Die Regeln gelten seit dem Tag, den jedes Modul nennt (Oö 18. 12. 2010, Tirol 3. 9. 2010 und 1. 1. 2020, Vorarlberg 18. 7. 2018
und 14. 9. 2021). Vor diesem Tag gibt die Funktion `amStichtag` `offen`; frühere Fassungen sind nicht modelliert. Die Inkrafttretensbestimmung
des Stammgesetzes Vorarlberg steht nicht im Gesamttext und ist nicht gelesen; § 18 Abs 3 und § 19 betreffen nur Novellen.
Übergangsregeln: der Zeitraum der Interoperabilität in Oö § 5 Abs 2, Tirol § 5 Abs 3 und Vorarlberg § 18 Abs 2 (Erlassung der Durchführungsbestimmungen).

## Rechtsprechung

Keine Entscheidung gefunden: RIS-Suche nach dem Titel jedes der drei Gesetze (Vwgh, Lvwg, Vfgh) am 31. Dezember 2026.

## Befunde

* Gesamteinnahmen über dem Deckel sind nach dem Wortlaut unzulässig („nicht übersteigen“); das Modell sagt dann „nein“.
* Die Fristen des Zeitraums beginnen erst mit der Erlassung der Durchführungsbestimmungen; sie betreffen die Interoperabilität (Anpassung), nicht die Nutzung durch andere Behörden (dafür § 10 ohne Frist); das Modell kennt diesen Tag nicht und setzt kein Datum.

## Nicht modelliert

* Die Fristen der Metadaten (Oö § 4 Abs 4, Tirol § 4 Abs 2: 3. Dezember 2010 und 2013) sind abgelaufen; sie bleiben außer Betracht.
* Der Bericht der Landesregierung (Vorarlberg § 15 Abs 1: Veröffentlichung spätestens am 31. März jedes zweiten Jahres; Oö § 14 und Tirol § 13 verlangen nur die Übermittlung an den Bundesminister) hat keinen Anfang im Gesetz; er ist keine Pflicht gegenüber Bürgern.
* Die Nutzung durch ausländische Stellen (Oö § 11, Tirol § 11, Vorarlberg § 12) ist nicht modelliert, auch nicht die Entgeltfreiheit für EU-Berichtspflichten (Oö § 11 Abs 2).
* Geltungsbereich (Oö und Tirol § 2, Vorarlberg § 2 und § 3): Der Geltungsbereich wird vorausgesetzt, auch die Zustimmung Dritter bei geistigem Eigentum (Oö § 2 Abs 3, Tirol § 2 Abs 3, Vorarlberg § 3 Abs 2) und die Einschränkung für andere Stellen bei rechtlich vorgeschriebener Sammlung (Oö und Tirol § 2 Abs 4, Vorarlberg § 3 Abs 3).
* Der Anspruch auf Festlegung eines Entgelts durch Bescheid (Oö § 15, Vorarlberg § 13): Verfahren, nicht modelliert.
* Die elektronische Abwicklung kostenpflichtiger Dienste (Oö und Tirol § 9 Abs 4, Vorarlberg § 10 Abs 4) und die Lizenzen: Voraussetzung, nicht modelliert.
* Selbstfinanzierung und andere Vorschriften bei der Nutzungsentgelt-Grenze (Oö § 10 Abs 4): nicht modelliert; `ooeTirolNutzungEingehalten` prüft nur den Deckel.

@nicht-modelliert 20000623/p8@LOO40010833/abs3: Beschränkung der Dienste des elektronischen Geschäftsverkehrs aus den Gründen des Abs 2
@nicht-modelliert 20000623/p8@LOO40010833/abs4: enge Auslegung und Abwägung im Einzelfall; Folge: ein Grund allein genügt nicht, das Interesse am Zugang kann überwiegen
@nicht-modelliert 20000623/p9@LOO40010834/abs4: Abwicklung im elektronischen Geschäftsverkehr und Lizenzen
@nicht-modelliert 20000623/p10@LOO40010835/abs1: Pflicht, den Zugang unter öffentlichen Stellen zu ermöglichen
@nicht-modelliert 20000623/p10@LOO40010835/abs3: keine praktischen Hindernisse bei der Nutzung
@nicht-modelliert 20000623/p10@LOO40010835/abs4/satz1: Befugnis, Lizenzen zu erteilen oder Entgelte zu verlangen
@nicht-modelliert 20000623/p10@LOO40010835/abs4/satz2: Vereinbarkeit mit der leichten Nutzbarkeit
@nicht-modelliert 20000623/p10@LOO40010835/abs5: Entgelte und Bedingungen im Voraus festlegen, Berechnungsgrundlagen auf Anfrage
@nicht-modelliert 20000623/p9@LOO40010834/abs2/satz2: Beispiel für den Zweck des Entgelts
@nicht-modelliert 20000623/p9@LOO40010834/abs2/satz3: Ausschluss kommerzieller Weiterverwendung; Folge: die Bereitstellung kann beschränkt sein
@nicht-modelliert 20000437/p8@LTI40043283/abs3: Beschränkung der Dienste des elektronischen Geschäftsverkehrs aus den Gründen des Abs 2
@nicht-modelliert 20000437/p8@LTI40043283/abs4: enge Auslegung und Abwägung im Einzelfall; Folge: ein Grund allein genügt nicht, das Interesse am Zugang kann überwiegen
@nicht-modelliert 20000437/p9@LTI40029248/abs4: Abwicklung im elektronischen Geschäftsverkehr und Lizenzen
@nicht-modelliert 20000437/p10@LTI40043284/abs1: Pflicht, den Zugang unter öffentlichen Stellen zu ermöglichen
@nicht-modelliert 20000437/p10@LTI40043284/abs3: keine praktischen Hindernisse bei der Nutzung
@nicht-modelliert 20000437/p10@LTI40043284/abs4/satz1: Befugnis, Lizenzen zu erteilen oder Entgelte zu verlangen
@nicht-modelliert 20000437/p10@LTI40043284/abs4/satz2: Vereinbarkeit mit der leichten Nutzbarkeit
@nicht-modelliert 20000437/p10@LTI40043284/abs5: Entgelte und Bedingungen im Voraus festlegen, Berechnungsgrundlagen auf Anfrage
@nicht-modelliert 20000437/p9@LTI40029248/abs2/satz2: Beispiel für den Zweck des Entgelts
@nicht-modelliert 20000437/p9@LTI40029248/abs2/satz3: Ausschluss kommerzieller Weiterverwendung; Folge: die Bereitstellung kann beschränkt sein
@nicht-modelliert 20000623/p9@LOO40010834/abs2/satz4: Berechnungsgrundlagen auf Anfrage
@nicht-modelliert 20000623/p9@LOO40010834/abs3/satz3: Orientierung an den Kosten des Abrechnungszeitraums, Bedachtnahme auf die Stellen
@nicht-modelliert 20000623/p9@LOO40010834/abs3/satz4: Berechnungsgrundlagen auf Anfrage
@nicht-modelliert 20000437/p9@LTI40029248/abs2/satz4: Berechnungsgrundlagen auf Anfrage
@nicht-modelliert 20000437/p9@LTI40029248/abs3/satz3: Orientierung an den Kosten des Abrechnungszeitraumes, Bedachtnahme auf die Stellen
@nicht-modelliert 20000623/p5@LOO40010830/abs1: Pflicht zur Anpassung nach Durchführungsbestimmungen; nur die Fristdauer ist gerechnet
@nicht-modelliert 20000623/p5@LOO40010830/abs3: Austausch von Informationen, nicht gerechnet
@nicht-modelliert 20000623/p5@LOO40010830/abs4: Kohärenz über Grenzen hinweg, Abstimmungspflicht
@nicht-modelliert 20000437/p5@LTI40029244/abs1: Pflicht zur Anpassung nach Durchführungsbestimmungen; nur die Fristdauer ist gerechnet
@nicht-modelliert 20000437/p5@LTI40029244/abs2: Wege der Anpassung, nicht gerechnet
@nicht-modelliert 20000437/p5@LTI40029244/abs4: Vorgaben anderer Rechtsvorschriften bei Netzzugang
@nicht-modelliert 20000437/p5@LTI40029244/abs5: Kohärenz über Grenzen hinweg, Abstimmungspflicht
@nicht-modelliert 20000089/p18@LVB40001263/abs1: Fristen für Metadaten bis 2010 und 2013, abgelaufen
@nicht-modelliert 20000089/p18@LVB40001263/abs3: Inkrafttreten der Sammelnovelle 2013
-/

namespace AustrianLawLean.GeoDIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Dienste, nach denen die Entgeltregeln unterscheiden. `download` umfasst die Downloaddienste und die Dienste zum Abrufen von Geodatendiensten
(Oö und Tirol § 9 Abs 3, Vorarlberg § 10 Abs 3). `transformation` hat keine Entgeltregel im Gesetz. -/
inductive Dienst where
  /-- Suchdienste: unentgeltlich (Oö und Tirol § 9 Abs 1, Vorarlberg § 10 Abs 1). -/
  | suche
  /-- Darstellungsdienste (Oö und Tirol § 9 Abs 2, Vorarlberg § 10 Abs 2). -/
  | darstellung
  /-- Downloaddienste und Dienste zum Abrufen von Geodatendiensten. -/
  | download
  /-- Transformationsdienste. -/
  | transformation
  deriving DecidableEq, Repr

/-- Deckel (Betrag in Cent): `betrag` überschreitet `basis` zuzüglich der angemessenen Spanne nicht.
    @key 20000623/p9@LOO40010834/abs3/satz2 @key 20000437/p9@LTI40029248/abs3/satz2 -/
def deckelEingehalten (betrag basis spanne : Nat) : Bool :=
  decide (betrag ≤ basis + spanne)

/-- Grenzkostendeckel (Vorarlberg § 10 Abs 3, in Cent): das Entgelt je Dokument überschreitet die Grenzkosten nicht.
    @key 20000089/p10@LVB40041852/abs3/satz2 -/
def grenzkostenEingehalten (entgelt grenzkosten : Nat) : Bool :=
  decide (entgelt ≤ grenzkosten)

/-- Gründe nach § 8 Abs 1 Oö und Tirol bzw. § 9 Abs 1 Vorarlberg: die öffentliche Sicherheit, die Landesverteidigung und die internationalen Beziehungen. -/
structure Abs1Gruende where
  sicherheit : Wertung
  landesverteidigung : Wertung
  internationaleBeziehungen : Wertung

/-- Beschränkung durch die Gründe des Abs 1 (eine Oder-Verknüpfung nach Kleene).
    @key 20000623/p8@LOO40010833/abs1 @key 20000437/p8@LTI40043283/abs1 -/
def Abs1Gruende.beschraenkt (g : Abs1Gruende) : Wertung :=
  oder (oder g.sicherheit g.landesverteidigung) g.internationaleBeziehungen

/-- Gründe, die § 10 Abs 2 Oö und Tirol bzw. § 11 Abs 2 Vorarlberg für die Nutzung durch öffentliche Stellen nennt.
`gerichtsverfahren` umfasst laufende Gerichtsverfahren, ein faires Verfahren und die Untersuchung; bei der Nutzung nennen Oberösterreich und Tirol nur die strafrechtliche Untersuchung, Vorarlberg auch die disziplinarrechtliche (Vorarlberg-Modul). -/
structure NutzungGruende where
  gerichtsverfahren : Wertung
  sicherheit : Wertung
  landesverteidigung : Wertung
  internationaleBeziehungen : Wertung
  personenbezogen : Wertung

/-- Die Nutzung durch eine öffentliche Stelle ist ausgeschlossen, wenn einer der Gründe zutrifft.
    @key 20000623/p10@LOO40010835/abs2 @key 20000437/p10@LTI40043284/abs2 -/
def NutzungGruende.ausgeschlossen (g : NutzungGruende) : Wertung :=
  oder (oder (oder (oder g.gerichtsverfahren g.sicherheit) g.landesverteidigung) g.internationaleBeziehungen) g.personenbezogen

/-- Emissionsausnahme (Oö und Tirol § 8 Abs 5, Vorarlberg § 9 Abs 4). `e` ist die Tatfrage, ob Emissionen in die Umwelt betroffen sind.
`voll` verknüpft alle Gründe, `ohneEmission` nur die, die bei Emissionen noch gelten. Ist `e` offen, bleibt das Ergebnis nur offen,
wenn beide Verknüpfungen verschieden ausgehen (so die Regel zu offenen Lesarten).
    @key 20000623/p8@LOO40010833/abs5 @key 20000437/p8@LTI40043283/abs5 -/
def emissionsFilter (e voll ohneEmission : Wertung) : Wertung :=
  match e with
  | ja => ohneEmission
  | nein => voll
  | offen => if voll = ohneEmission then voll else offen

/-- Gründe des § 8 Abs 2 Oö und Tirol (Z 2 bis 7 bzw. lit b bis g): Vertraulichkeit der Verfahren, laufende Gerichtsverfahren
(einschließlich der strafrechtlichen und disziplinarrechtlichen Untersuchungen), Geschäfts- oder Betriebsgeheimnisse, geistiges Eigentum,
personenbezogene Daten, Schutz der Umwelt. -/
structure Abs2Gruende where
  verfahrensVertraulichkeit : Wertung
  gerichtsverfahren : Wertung
  geschaeftsgeheimnis : Wertung
  geistigesEigentum : Wertung
  personenbezogen : Wertung
  umweltschutz : Wertung

/-- Beschränkung des Zugangs nach § 8 Oö und Tirol. Suchdienste: nur die Gründe des Abs 1. Die übrigen Dienste: auch die des Abs 2, bei
Emissionen ohne die Gründe Z 2, 4, 6 und 7 (Oö Abs 5) bzw. lit b, d, f und g (Tirol Abs 5). Dieselbe Sperre, nach beiden Gesetzen.
    @key 20000623/p8@LOO40010833/abs2 @key 20000437/p8@LTI40043283/abs2 -/
def ooeTirolBeschraenkt (d : Dienst) (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) : Wertung :=
  match d with
  | .suche => a.beschraenkt
  | _ =>
    emissionsFilter e
      (oder a.beschraenkt (oder b.verfahrensVertraulichkeit (oder b.gerichtsverfahren (oder b.geschaeftsgeheimnis
        (oder b.geistigesEigentum (oder b.personenbezogen b.umweltschutz))))))
      (oder a.beschraenkt (oder b.gerichtsverfahren b.geistigesEigentum))

/-- Ein Sachverhalt vor dem Beginn der modellierten Fassung (`beginn`) ist nicht beantwortbar: `offen`; sonst die Wertung `w`. -/
def amStichtag (stichtag beginn : Datum) (w : Wertung) : Wertung :=
  if Datum.lt stichtag beginn then offen else w

/-- Fristdauer der Interoperabilität in Monaten (Oö § 5 Abs 2, Tirol § 5 Abs 3, Vorarlberg § 18 Abs 2). `ja`: neu gesammelt oder weitgehend umstrukturiert (zwei Jahre);
`nein`: sonst in Verwendung (sieben Jahre); `offen`: nicht entschieden.
    @key 20000623/p5@LOO40010830/abs2 @key 20000437/p5@LTI40029244/abs3 @key 20000089/p18@LVB40001263/abs2 -/
def interoperabilitaetMonate : Wertung → Option Nat
  | ja => some 24
  | nein => some 84
  | offen => none

/-- Die Regel „sofern nicht sonstige Rechtsvorschriften die Unentgeltlichkeit oder geringere Entgelte vorsehen“ (Oö, Tirol § 9 Abs 2 und 3);
Vorarlberg § 10 Abs 2 und 3 sagt dasselbe mit anderen Worten. `ja`: eine andere Vorschrift regelt Höhe oder Ausschluss, das Modell sagt dann nur `offen`;
`nein`: keine andere Vorschrift, das Entgelt ist nicht ausgeschlossen. Lesart: Eine Vorschrift, die nur ‚geringere‘ Entgelte vorsieht, schließt ein Entgelt nicht aus; das Modell trennt beides nicht und gibt `offen`, weil die Höhe fehlt. -/
def sonstRegelung : Wertung → Wertung
  | ja => offen
  | nein => ja
  | offen => offen

/-- Darstellungsdienste: ein Entgelt ist nur zulässig, wenn es die Wartung der Geodatensätze sichert (Oö und Tirol § 9 Abs 2, Vorarlberg § 10 Abs 2
„wenn das Entgelt die Wartung … sichert“), und keine andere Vorschrift entgegensteht.
    @key 20000623/p9@LOO40010834/abs2/satz1 @key 20000437/p9@LTI40029248/abs2/satz1 -/
def darstellungErlaubt (wartung sonst : Wertung) : Wertung :=
  match wartung with
  | nein => nein
  | ja => sonstRegelung sonst
  | offen => offen

/-- Entgelt für einen Dienst nach § 9 Oö und Tirol (Cent). `wartung`: das Entgelt sichert die Wartung (Abs 2). `sonst`: eine andere Vorschrift sieht
Unentgeltlichkeit oder ein geringeres Entgelt vor. `einnahmen`, `kosten`, `spanne`: Gesamteinnahmen, Kosten, Gewinnspanne (Abs 3).
    @key 20000623/p9@LOO40010834/abs1 @key 20000623/p9@LOO40010834/abs3/satz1 @key 20000437/p9@LTI40029248/abs1 @key 20000437/p9@LTI40029248/abs3/satz1 -/
def ooeTirolEntgelt (d : Dienst) (wartung sonst : Wertung) (einnahmen kosten spanne : Nat) : Wertung :=
  match d with
  | .suche => nein
  | .darstellung => darstellungErlaubt wartung sonst
  | .download =>
    if deckelEingehalten einnahmen kosten spanne then sonstRegelung sonst else nein
  | .transformation => offen

/-- Entgelt für die Nutzung durch öffentliche Stellen (§ 10 Abs 4): höchstens Minimum zuzüglich Gewinnspanne (Cent).
    @key 20000623/p10@LOO40010835/abs4/satz3 @key 20000437/p10@LTI40043284/abs4/satz3 -/
def ooeTirolNutzungEingehalten (entgelt minimum spanne : Nat) : Bool :=
  deckelEingehalten entgelt minimum spanne

/-! ## Sätze -/

/-- Spanne: wird der Deckel mit einer größeren Spanne gerechnet, bleibt er eingehalten. -/
theorem geodaten_deckel_spanne_monoton {betrag basis s s' : Nat}
    (h : deckelEingehalten betrag basis s = true) (hs : s ≤ s') :
    deckelEingehalten betrag basis s' = true := by
  unfold deckelEingehalten at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Beispiel: 1 100 Euro bei Kosten von 1 000 Euro und einer Spanne von 100 Euro ist zulässig, 1 101 Euro nicht. -/
example : deckelEingehalten 110000 100000 10000 = true := by decide
example : deckelEingehalten 110100 100000 10000 = false := by decide

/-- Beispiel: Grenzkosten (Vorarlberg) von 10 Euro lassen kein Entgelt von 11 Euro zu. -/
example : grenzkostenEingehalten 1000 1000 = true := by decide
example : grenzkostenEingehalten 1100 1000 = false := by decide

/-- Nur 24 oder 84 Monate kommen je heraus, und nie beides: die Dauer hängt allein an der Wertung. -/
theorem geodaten_interop_nur_24_oder_84 (w : Wertung) (m : Nat)
    (h : interoperabilitaetMonate w = some m) : m = 24 ∨ m = 84 := by
  cases w <;> simp [interoperabilitaetMonate] at h <;> omega

/-- Beispiel: Neu gesammelte Daten zwei Jahre, bestehende sieben Jahre, unentschiedene keine Zahl. -/
example : interoperabilitaetMonate ja = some 24 ∧ interoperabilitaetMonate nein = some 84 ∧
    interoperabilitaetMonate offen = none := by decide

/-- Eine Sperre aus einem Grund, der bei Emissionen nicht gilt, sperrt nicht: Bei `e = ja` kommt es nur auf die verbleibenden Gründe an. -/
theorem geodaten_emission_ja_nur_verbleibend (voll ohne : Wertung) :
    emissionsFilter ja voll ohne = ohne := rfl

/-- Beispiel: Ist der einzige zutreffende Grund der Umweltschutz und sind Emissionen betroffen, sperrt er nicht, sonst schon. -/
example : emissionsFilter ja ja nein = nein := by decide
example : emissionsFilter nein ja nein = ja := by decide
example : emissionsFilter offen ja nein = offen := by decide
example : emissionsFilter offen ja ja = ja := by decide

/-- Die Unentgeltlichkeit einer anderen Vorschrift (`ja`) nimmt dem Modell die Antwort „ja“: es sagt dann `offen`. -/
theorem geodaten_sonst_ja_nie_ja (w : Wertung) (h : w = ja) : sonstRegelung w ≠ ja := by
  subst h
  decide

/-- Beispiel: Darstellungsdienst ohne Wartungszweck ist nicht zulässig, mit Wartungszweck und ohne andere Regel ja. -/
example : darstellungErlaubt nein nein = nein := by decide
example : darstellungErlaubt ja nein = ja := by decide
example : darstellungErlaubt ja ja = offen := by decide

end AustrianLawLean.GeoDIG
