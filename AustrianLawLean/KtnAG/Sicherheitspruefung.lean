import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Aufzugsverordnung (K-AV): sicherheitstechnische Prüfung bestehender Aufzüge (§§ 3, 5, 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, Fassung vom 25. Dezember 2026, Kärntner Aufzugsverordnung – K-AV (Gesetzesnummer 20000757,
LGBl. Nr. 76/2012), CC BY 4.0. § 3 (`LKT40018863`), § 5 (`LKT40018865`), § 6 (`LKT40018866`), gültig ab 1. September 2012.

Zitate (wörtlich):
* **§ 3:** „sind vom Betreiber spätestens bis 30. April 2013 einer sicherheitstechnischen Prüfung durch eine Prüfstelle für
  Aufzüge zu unterziehen.“
* **§ 5 Abs 2:** „Sofern der Betreiber eine Prüfstelle für Aufzüge nicht rechtzeitig betraut, hat der Aufzugsprüfer nach
  Setzung einer Nachfrist von zwei Monaten die Behörde zu befassen.“
* **§ 5 Abs 3:** „Wird diesem behördlichen Auftrag nicht innerhalb einer angemessen festzusetzenden Frist nachgekommen, hat die
  Behörde mit einer Sperre des Aufzuges vorzugehen.“

## Annahmen und Lesarten

1. **Stichtag.** `fristBis` ist der 30. April 2013 (ein Dienstag). `pruefungRechtzeitig` und `behoerdeZuBefassen` geben vor dem
   Inkrafttreten der Verordnung (1. September 2012) `offen`.
2. **Erfasste Anlagen.** ‚Aufzüge‘ sind Aufzüge im Sinn des § 2 lit. a K-AG (§ 1 K-AV); Hebeeinrichtungen und andere
   Hebeanlagen erfasst die Verordnung nicht (`pruefpflichtig` ergibt `.nein`).
3. **Nachfristen.** Die Nachfrist von zwei Monaten (§ 5 Abs 2 und 3) läuft ab dem Tag, an dem sie gesetzt wird; ob ihr Ende an
   einem freien Tag weiterläuft, ist `offen`.

**Anwendungsbereich** ist vorausgesetzt: überwachungsbedürftige Hebeanlage nach § 1 K-AG, keine Ausnahme des § 1 Abs 5 K-AG
(unter anderem keine Anlage in einer gewerblichen Betriebsanlage, lit a).

## Geltungsbeginn

Die K-AV trat mit 1. September 2012 in Kraft (§ 7 Abs 1) und ist seither unverändert. § 3 verlangt die Prüfung bis 30. April
2013; später in Verkehr gebrachte Aufzüge ohne CE-Kennzeichnung nennt die Verordnung nicht.

Jede Entscheidungsfunktion kennt den Tag des beurteilten Vorgangs (`stichtag`, sonst ihre eigene Tagesangabe) und gibt vor dem
ersten Tag der gelesenen Fassung `offen` oder `none`.

## Rechtsprechung

Abfrage im RIS (Lvwg, Entscheidungstexte, ‚sicherheitstechnische Prüfung UND Aufzug‘): 6 Treffer, keiner zur K-AV.

## Nicht modelliert

* § 4 (Prüfbereiche), § 5 Abs 1 lit. a bis c und e (Verfahrensschritte), lit. d (Befassung der Behörde innerhalb von zwei
  Monaten nach verweigerter Ergänzung des Prüfberichts), § 6 (Sicherheitsbauteile, keine Anzeigepflicht).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 5 Kärntner Aufzugsverordnung (Frist 30. April 2013, Nachfristen) | `pruefungsfrist`, `behoerdeZuBefassen`

namespace AustrianLawLean.KtnAG.Sicherheitspruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten der K-AV. -/
def fassungAb : Datum := ⟨2012, 9, 1⟩

/-- § 3: letzter Tag der Prüfung. -/
def fristBis : Datum := ⟨2013, 4, 30⟩

/-- Die Merkmale eines Aufzugs, die § 1 und § 3 nennen. -/
structure Aufzug where
  /-- Aufzug im Sinn des § 2 lit. a K-AG. -/
  istAufzug : Bool
  /-- Nach der ASV 1996 oder der ASV 2008 in Verkehr gebracht. -/
  nachAsv : Bool
  /-- Mit CE-Kennzeichnung. -/
  ceKennzeichen : Bool
  deriving DecidableEq, Repr

/-- § 3: ist der Aufzug zu prüfen? Maßgeblich ist das Inverkehrbringen nach ASV 1996 oder 2008; der Text folgert daraus die
    fehlende CE-Kennzeichnung („und daher insbesondere nicht mit der CE-Kennzeichnung versehen sind“). Trägt ein nicht so in
    Verkehr gebrachter Aufzug dennoch ein CE-Zeichen (etwa nach einer späteren Sicherheitsverordnung), ist das Ergebnis `offen`
    (Lesart). -/
def pruefpflichtig (stichtag : Datum) (a : Aufzug) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (if !a.istAufzug || a.nachAsv then .nein
  else if a.ceKennzeichen then .offen else .ja)

example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, false, false⟩ = .ja := by decide
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, false, true⟩ = .offen := by decide
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨true, true, true⟩ = .nein := by decide
example : pruefpflichtig ⟨2027, 1, 1⟩ ⟨false, false, false⟩ = .nein := by decide

/-- § 3: letzter Tag der Prüfung für diesen Aufzug; `none`, wenn die Pflicht nicht feststeht. -/
def pruefungsfrist (a : Aufzug) : Option Datum := if pruefpflichtig fassungAb a = .ja then some fristBis else none

/-- War die Prüfung am Tag `tag` rechtzeitig? `offen`, wenn die Pflicht nicht feststeht (kein Urteil) oder der Tag vor dem
    Inkrafttreten liegt. -/
def pruefungRechtzeitig (a : Aufzug) (tag : Datum) : Wertung :=
  if tag.lt fassungAb then .offen
  else match pruefpflichtig tag a with
    | .ja => rechtzeitigMitOderOhneVerschiebung fristBis tag
    | _ => .offen

example : pruefungsfrist ⟨true, false, false⟩ = some ⟨2013, 4, 30⟩ := by decide
example : pruefungsfrist ⟨true, true, true⟩ = none := by decide
example : pruefungRechtzeitig ⟨true, false, false⟩ ⟨2013, 4, 30⟩ = .ja := by decide +kernel
example : pruefungRechtzeitig ⟨true, false, false⟩ ⟨2013, 5, 1⟩ = .nein := by decide +kernel
example : pruefungRechtzeitig ⟨true, true, true⟩ ⟨2013, 5, 1⟩ = .offen := by decide +kernel
example : pruefungRechtzeitig ⟨true, false, false⟩ ⟨2012, 8, 31⟩ = .offen := by decide +kernel

/-- § 5 Abs 2 und 3: nach Ablauf der Nachfrist von zwei Monaten hat der Aufzugsprüfer die Behörde zu befassen. `gesetzt` ist
    der Tag, an dem die Nachfrist gesetzt wurde, `erfuelltAm` der Tag der Betrauung oder Abhilfe (falls erfolgt). Nach
    fruchtlosem Ablauf bleibt die Pflicht (Lesart). -/
def behoerdeZuBefassen (gesetzt heute : Datum) (erfuelltAm : Option Datum) : Wertung :=
  if gesetzt.lt fassungAb then .offen
  else (rechtzeitigMitOderOhneVerschiebung (gesetzt.plusMonate 2) (erfuelltAm.getD heute)).nicht

example : behoerdeZuBefassen ⟨2013, 5, 2⟩ ⟨2013, 7, 2⟩ none = .nein := by decide +kernel
example : behoerdeZuBefassen ⟨2013, 5, 2⟩ ⟨2013, 7, 3⟩ none = .ja := by decide +kernel
example : behoerdeZuBefassen ⟨2013, 5, 2⟩ ⟨2013, 9, 3⟩ (some ⟨2013, 7, 1⟩) = .nein := by decide +kernel
example : behoerdeZuBefassen ⟨2013, 5, 2⟩ ⟨2013, 9, 3⟩ (some ⟨2013, 8, 1⟩) = .ja := by decide +kernel
/-- Nachfrist ab 13. Mai 2013 endet am Samstag, 13. Juli 2013: am Montag offen. -/
example : behoerdeZuBefassen ⟨2013, 5, 13⟩ ⟨2013, 7, 15⟩ none = .offen := by decide +kernel
example : behoerdeZuBefassen ⟨2012, 5, 13⟩ ⟨2012, 8, 15⟩ none = .offen := by decide +kernel

/-- § 5 Abs 2 Satz 3 und Abs 3 Satz 3: die Behörde hat zu sperren, wenn ihrem Auftrag nicht innerhalb der gesetzten Frist
    nachgekommen wird. -/
def sperreNachAuftrag (stichtag : Datum) (auftragErteilt fristAbgelaufen befolgt : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (auftragErteilt && fristAbgelaufen && !befolgt)

/-- Ohne behördlichen Auftrag gibt es keine Sperre nach § 5, auch wenn alle Fristen abgelaufen sind. -/
theorem keine_sperre_ohne_auftrag (s : Datum) (hs : s.lt fassungAb = false)
    (f b : Bool) : sperreNachAuftrag s false f b = some false := by
  simp [sperreNachAuftrag, hs]

example : sperreNachAuftrag ⟨2027, 1, 1⟩ false true false = some false := keine_sperre_ohne_auftrag ⟨2027, 1, 1⟩ (by decide) true false
example : sperreNachAuftrag ⟨2027, 1, 1⟩ true true false = some true := by decide
example : sperreNachAuftrag ⟨2027, 1, 1⟩ true false false = some false := by decide
example : sperreNachAuftrag ⟨2027, 1, 1⟩ true true true = some false := by decide

/-! ## Vor der gelesenen Fassung: kein Ergebnis -/

example : pruefpflichtig ⟨2012, 8, 31⟩ ⟨true, false, false⟩ = .offen := by decide
example : sperreNachAuftrag ⟨2012, 8, 31⟩ true true false = none := by decide

end AustrianLawLean.KtnAG.Sicherheitspruefung
