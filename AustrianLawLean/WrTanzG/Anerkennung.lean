import AustrianLawLean.WrTanzG.Betrieb
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Wiener Tanzschulgesetz 1996: Nachsicht, Prüfungskommission, Anzeigebelege und Anerkennung von Berufsqualifikationen

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000174, Fassung vom 28. Dezember 2026 (LGBl. Nr. 12/1997 in der Fassung LGBl. Nr. 40/2024).

Zitate (Dokumentnummern `LWI…`):
* **§ 5 Abs 3** (`LWI40017089`, Auszug): „Die Nachsicht von der vorgeschriebenen Tanzlehrprüfung (§ 6) ist zu erteilen, wenn die Nachsichtswerberin
  bzw. der Nachsichtswerber die sonstigen persönlichen Voraussetzungen erfüllt“.
* **§ 6 Abs 2** (`LWI40017090`, Auszug): „auf die Dauer von fünf Jahren bestellt. Sie besteht aus einer bzw. einem Vorsitzenden und drei weiteren
  Mitgliedern.“ und „Werden die Vorschläge nicht binnen einer Frist von 4 Wochen erstattet, hat die Wiener Landesregierung die Berufung nach Anhörung
  der säumigen Stelle vorzunehmen.“
* **§ 8 Abs 4** (`LWI40017092`, Auszug): „bereits in den letzten fünf Jahren Bestandteil einer rechtswirksamen Anzeige“.
* **§ 18 Abs 3** (`LWI40017110`): „Die für die Ausübung ihrer beruflichen Tätigkeit erforderlichen Kenntnisse der deutschen Sprache liegen jedenfalls
  vor, wenn das Sprachniveau B1 nachgewiesen wird.“
* **§ 20 Abs 2 Z 1** (`LWI40017112`, Auszug): „innerhalb der letzten zehn Jahre mindestens ein Jahr lang in Vollzeit“.
* **§ 21 Abs 1** (`LWI40017113`, Auszug): „die Absolvierung eines höchstens dreijährigen Anpassungslehrgangs oder die Ablegung einer Eignungsprüfung
  vorschreiben“.
* **§ 21 Abs 5** (`LWI40017113`, Auszug): „Die Eignungsprüfung ist innerhalb von sechs Monaten nach ihrer Vorschreibung“.
* **§ 22 Abs 4** (`LWI40017114`): „Die Bescheinigungen gemäß Abs. 1 Z 3 dürfen bei ihrer Vorlage nicht älter als drei Monate sein.“
* **§ 25 Abs 2** (`LWI40017117`, Auszug): „mindestens ein Jahr im Niederlassungsmitgliedstaat rechtmäßig ausgeübt hat, sofern dieser Beruf dort
  nicht reglementiert ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Wie in `WrTanzG.Betrieb`: vor dem 5. März 2025 antworten die Funktionen mit `none`; frühere Fassungen sind nicht modelliert. Für am 5. März 2025 anhängige Verfahren gilt die
frühere Fassung weiter (§ 31 Abs 4), und vor diesem Tag anerkannte Qualifikationen behalten ihre Gültigkeit (§ 31 Abs 3); beides ist in diesen
Funktionen nicht abgebildet (`WrTanzG.Betrieb.verfahrenAltesRecht`).

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `ris.py judikatur --suchworte Tanzschule` (Justiz: 5 Treffer; LVwG: 13 Treffer, die 10 gezeigten zu anderen
Gesetzen) und `--suchworte Tanzlehrer --gericht Vwgh` (1 Treffer: VwGH 2013/02/0175 zum NÖ Veranstaltungsgesetz 2007). Zu den modellierten Stellen wurde keine Entscheidung gefunden.

## Befunde

* **B1 reicht immer (`wr_b1_genuegt`):** Wer das Sprachniveau B1 nachweist, erfüllt die Sprachanforderung; ohne den Nachweis entscheidet die Wertung,
  welches Niveau der Beruf verlangt.
* **Nach sechs Monaten wechselt die Zuständigkeit für die Eignungsprüfung (`wr_pruefung_zustaendig`):** Danach prüft die Behörde, nicht mehr die
  Prüfungskommission.
* **Ein Jahr Praxis entfällt bei reglementiertem Beruf (`wr_dienstleistung_beispiele`):** Das Jahr in zehn Jahren wird nur verlangt, wenn der Beruf im
  Niederlassungsstaat nicht reglementiert ist.

**Annahmen und Lesarten:**
* *Lesart (§ 6 Abs 2):* Ein Sechservorschlag bringt zwei der drei weiteren Mitglieder, ein Dreiervorschlag das dritte; die Berufung des Vorsitzes folgt
  keinem Vorschlag. Der Wortlaut des Satzes zum Vorsitz ist verstümmelt (er endet nach ‚Anhörung‘ ohne Angabe, wer gehört wird).
* *Lesart (§ 6 Abs 2, Fristbeginn):* Das Gesetz nennt keinen Beginn der vier Wochen; das Modell zählt ab einer Aufforderung zum Vorschlag.
* *Frühjahr 2020:* Die Fristen rechnet `GrundverkehrFrist.behoerdenfrist`; sie bleibt bis zum verlängerten Ende `offen`.
* *Fristen:* Ob das Ende der Vier-Wochen-, Sechs-Monats- und Drei-Monats-Frist auf den nächsten Werktag rückt, sagt das Gesetz nicht: Zwischen
  rechnerischem und verschobenem Ende ist offen (`GrundverkehrFrist.behoerdenfrist`).
* *Lesart (§ 20 Abs 2 Z 1):* ‚ein Jahr in Vollzeit oder in Teilzeit entsprechend‘ = mindestens zwölf Vollzeitmonate.
* *Lesart (§ 22 Abs 4):* An dem Tag, der drei Monate nach der Ausstellung liegt, ist die Bescheinigung noch nicht älter als drei Monate.

## Nicht modelliert

§ 6 Abs 1 und 3 (Verordnung), § 16 Abs 1 und § 19 (Geltungsbereich und Qualifikationsniveau), § 18 Abs 4 (Bescheid), § 21 Abs 2 und 4 (Abwägung,
Begründung), § 22 Abs 1 bis 3, 5 und 6 (Unterlagen), § 23 außer den Fristen in `WrTanzG.Betrieb`, § 26 (Berufsbezeichnung bei Dienstleistungen),
§ 27 (Wirkungsbereich).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 8, 16, 18, 20, 21, 22, 24, 25 Wiener Tanzschulgesetz 1996 | `wr_b1_genuegt`, `wr_pruefung_zustaendig`, `wr_dienstleistung_beispiele`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WrTanzG.Betrieb

namespace AustrianLawLean.WrTanzG.Anerkennung

/-! ## Nachsicht (§ 5 Abs 3 und 4) -/

/-- § 5 Abs 3: Die Nachsicht ist zu erteilen, wenn die sonstigen persönlichen Voraussetzungen erfüllt sind und nach Bildungsgang und Tätigkeit die
Kenntnisse angenommen werden können (Wertung). -/
def nachsichtZuErteilen (stichtag : Datum) (sonstigeVoraussetzungen : Bool) (kenntnisse : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.und (Wertung.ofBool sonstigeVoraussetzungen) kenntnisse)

/-- § 5 Abs 4: Sind vor der Nachsicht beide Stellen gehört (Bezirksvertretung und Wirtschaftskammer)? -/
def nachsichtAnhoerungVollstaendig (stichtag : Datum) (bezirksvertretung wirtschaftskammer : Bool) : Option Bool :=
  inFassung stichtag (bezirksvertretung && wirtschaftskammer)

/-- Ohne die sonstigen Voraussetzungen nein; eine Stelle allein genügt nicht. -/
theorem wr_nachsicht_faelle :
    nachsichtZuErteilen ⟨2027, 1, 1⟩ true .ja = some .ja ∧ nachsichtZuErteilen ⟨2027, 1, 1⟩ false .ja = some .nein ∧
    nachsichtZuErteilen ⟨2027, 1, 1⟩ true .offen = some .offen ∧
    nachsichtAnhoerungVollstaendig ⟨2027, 1, 1⟩ true false = some false ∧
    nachsichtAnhoerungVollstaendig ⟨2027, 1, 1⟩ false true = some false ∧
    nachsichtAnhoerungVollstaendig ⟨2027, 1, 1⟩ true true = some true := by decide

/-! ## Prüfungskommission (§ 6 Abs 2) -/

/-- Zusammensetzung der Prüfungskommission. -/
structure Kommission where
  /-- Zahl der Vorsitzenden. -/
  vorsitz : Nat
  /-- Weitere Mitglieder aus dem Sechservorschlag der Wirtschaftskammer. -/
  ausSechservorschlag : Nat
  /-- Weitere Mitglieder aus dem Dreiervorschlag der Arbeiterkammer. -/
  ausDreiervorschlag : Nat
  /-- Weitere Mitglieder, die die Landesregierung ohne Vorschlag berufen hat. -/
  ohneVorschlag : Nat
  /-- Vor der Berufung des Vorsitzes wurde angehört (§ 6 Abs 2; wer, sagt der Wortlaut nicht). -/
  vorsitzNachAnhoerung : Bool
  /-- Die Wirtschaftskammer war säumig und wurde angehört. -/
  wkSaeumigAngehoert : Bool
  /-- Die Arbeiterkammer war säumig und wurde angehört. -/
  akSaeumigAngehoert : Bool
  /-- Zahl der Ersatzmitglieder (für den Vorsitz und jedes Mitglied). -/
  ersatz : Nat
  /-- Alle sind aus dem Kreis fachlich geeigneter Personen. -/
  fachlichGeeignet : Bool
  /-- Dauer der Bestellung in Jahren. -/
  bestelltAufJahre : Nat
  deriving Repr, DecidableEq

/-- § 6 Abs 2: ein Vorsitz und drei weitere Mitglieder, fachlich geeignet, auf fünf Jahre bestellt, je ein Ersatzmitglied. Zwei stammen aus dem
Sechser-, eines aus dem Dreiervorschlag; ist eine Stelle säumig (und angehört), beruft die Landesregierung insoweit ohne Vorschlag. -/
def kommissionOrdnungsgemaess (stichtag : Datum) (k : Kommission) : Option Bool :=
  inFassung stichtag
    (k.vorsitz == 1 && k.ausSechservorschlag + k.ausDreiervorschlag + k.ohneVorschlag == 3 &&
      (k.ausSechservorschlag == 2 || (k.wkSaeumigAngehoert && decide (k.ausSechservorschlag < 2))) &&
      (k.ausDreiervorschlag == 1 || (k.akSaeumigAngehoert && k.ausDreiervorschlag == 0)) &&
      k.ersatz == k.vorsitz + 3 && k.vorsitzNachAnhoerung && k.fachlichGeeignet && k.bestelltAufJahre == 5)

/-- Muster: vollständig besetzt nach beiden Vorschlägen. -/
def beispielKommission : Kommission :=
  { vorsitz := 1, ausSechservorschlag := 2, ausDreiervorschlag := 1, ohneVorschlag := 0, vorsitzNachAnhoerung := true, wkSaeumigAngehoert := false,
    akSaeumigAngehoert := false, ersatz := 4, fachlichGeeignet := true, bestelltAufJahre := 5 }

/-- Ohne Säumnis zählt jede Abweichung; nach Säumnis der Arbeiterkammer oder der Wirtschaftskammer darf ohne Vorschlag berufen werden. -/
theorem wr_kommission_faelle :
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ beispielKommission = some true ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ { beispielKommission with ausSechservorschlag := 3, ausDreiervorschlag := 0 } = some false ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ { beispielKommission with vorsitz := 2 } = some false ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ { beispielKommission with ersatz := 3 } = some false ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ { beispielKommission with ausDreiervorschlag := 0, ohneVorschlag := 1 } = some false ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩
      { beispielKommission with ausDreiervorschlag := 0, ohneVorschlag := 1, akSaeumigAngehoert := true } = some true ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩
      { beispielKommission with ausSechservorschlag := 0, ohneVorschlag := 2, wkSaeumigAngehoert := true } = some true ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ { beispielKommission with fachlichGeeignet := false } = some false ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ { beispielKommission with vorsitzNachAnhoerung := false } = some false ∧
    kommissionOrdnungsgemaess ⟨2027, 1, 1⟩ { beispielKommission with bestelltAufJahre := 4 } = some false := by
  decide

/-- § 6 Abs 2: Darf die Landesregierung ohne Vorschlag berufen? Ja, wenn die vier Wochen ohne fristgerechten Vorschlag abgelaufen sind (nach
Anhörung der säumigen Stelle). Ein verspäteter Vorschlag ist kein fristgerechter. -/
def berufungOhneVorschlag (stichtag aufforderung heute : Datum) (fristgerechtErstattet angehoert : Bool) : Option Wertung :=
  inFassung stichtag <|
    Wertung.und (Wertung.ofBool (!fristgerechtErstattet && angehoert))
      (Wertung.nicht (GrundverkehrFrist.behoerdenfrist aufforderung (Datum.plusTage aufforderung 28) heute))

/-- Aufforderung am Montag, 1. 3. 2027: Der 28. Tag, der 29. 3., ist Ostermontag (noch nein); am 30. 3. ist offen, ob die Frist bis dahin lief,
am 31. 3. darf berufen werden. -/
theorem wr_vorschlagsfrist_grenze :
    berufungOhneVorschlag ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ false true = some .nein ∧
    berufungOhneVorschlag ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ false true = some .offen ∧
    berufungOhneVorschlag ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ false true = some .ja ∧
    berufungOhneVorschlag ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ true true = some .nein ∧
    berufungOhneVorschlag ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ false false = some .nein := by decide +kernel

/-! ## Belege bei wiederholter Anzeige (§ 8 Abs 4) -/

/-- § 8 Abs 4: Müssen die Belege nach Abs 2 Z 1 und 2 neuerlich vorgelegt werden? `stichtag` ist der Tag der neuen Anzeige. Nein, wenn sie in den letzten fünf Jahren Teil einer
rechtswirksamen Anzeige waren, sich nichts geändert hat und die Behörde nicht zweifelt. Am fünften Jahrestag ist offen. -/
def belegeNeuVorzulegen (stichtag fruehereAnzeige : Datum) (rechtswirksam geaendert zweifel : Bool) : Option Wertung :=
  inFassung stichtag <|
    let ende := Datum.plusJahre fruehereAnzeige 5
    if !rechtswirksam || geaendert || zweifel then .ja
    else if Datum.lt stichtag ende then .nein else if Datum.lt ende stichtag then .ja else .offen

/-- Frühere Anzeige vom 10. 4. 2026: am 9. 4. 2031 keine neue Vorlage, am Jahrestag offen, am 11. 4. 2031 wieder; geänderte Tatsachen und Zweifel
verlangen sie sofort. -/
theorem wr_belege_grenze :
    belegeNeuVorzulegen ⟨2031, 4, 9⟩ ⟨2026, 4, 10⟩ true false false = some .nein ∧
    belegeNeuVorzulegen ⟨2031, 4, 10⟩ ⟨2026, 4, 10⟩ true false false = some .offen ∧
    belegeNeuVorzulegen ⟨2031, 4, 11⟩ ⟨2026, 4, 10⟩ true false false = some .ja ∧
    belegeNeuVorzulegen ⟨2027, 1, 1⟩ ⟨2026, 4, 10⟩ false false false = some .ja ∧
    belegeNeuVorzulegen ⟨2027, 1, 1⟩ ⟨2026, 4, 10⟩ true true false = some .ja ∧
    belegeNeuVorzulegen ⟨2027, 1, 1⟩ ⟨2026, 4, 10⟩ true false true = some .ja := by decide +kernel

/-! ## Sprachkenntnisse (§ 18) -/

/-- § 18 Abs 1 und 3: Liegen die erforderlichen Deutschkenntnisse vor? Der Nachweis von B1 genügt jedenfalls; sonst hängt es vom Beruf ab
(Wertung). -/
def sprachkenntnisse (stichtag : Datum) (b1Nachgewiesen : Bool) (sonstErforderlichesNiveau : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.oder (Wertung.ofBool b1Nachgewiesen) sonstErforderlichesNiveau)

/-- § 18 Abs 2: Darf die Behörde die Sprachkenntnisse prüfen? Erst nach der Anerkennung, nur bei erheblichen und konkreten Zweifeln und nur
verhältnismäßig. -/
def sprachpruefungZulaessig (stichtag : Datum) (anerkannt : Bool) (zweifelErheblichUndKonkret verhaeltnismaessig : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.und (Wertung.ofBool anerkannt) (Wertung.und zweifelErheblichUndKonkret verhaeltnismaessig))

/-- B1 genügt auch dann, wenn sonst nichts feststeht. -/
theorem wr_b1_genuegt (w : Wertung) : sprachkenntnisse ⟨2027, 1, 1⟩ true w = some .ja := by cases w <;> decide

/-- Anwendung: B1 genügt auch, wenn ein höheres Niveau verneint würde. -/
example : sprachkenntnisse ⟨2027, 1, 1⟩ true .nein = some .ja := wr_b1_genuegt .nein

/-- Vor der Anerkennung nie; ohne Zweifel nie. -/
theorem wr_sprachpruefung_faelle :
    sprachpruefungZulaessig ⟨2027, 1, 1⟩ false .ja .ja = some .nein ∧ sprachpruefungZulaessig ⟨2027, 1, 1⟩ true .nein .ja = some .nein ∧
    sprachpruefungZulaessig ⟨2027, 1, 1⟩ true .ja .nein = some .nein ∧ sprachpruefungZulaessig ⟨2027, 1, 1⟩ true .ja .ja = some .ja ∧
    sprachpruefungZulaessig ⟨2027, 1, 1⟩ true .offen .ja = some .offen ∧ sprachkenntnisse ⟨2027, 1, 1⟩ false .offen = some .offen := by decide

/-! ## Ausbildung aus einem anderen Bundesland (§ 16 Abs 2) -/

/-- § 16 Abs 2: Ist der Nachweis über eine erfolgreich abgeschlossene Ausbildung aus einem anderen Bundesland gleichgestellt? Sie muss den
Anforderungen der Tanzlehrprüfung im wesentlichen entsprechen (Wertung). -/
def anderesLandGleich (stichtag : Datum) (anderesBundesland erfolgreich : Bool) (imWesentlichenEntsprechend : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.und (Wertung.ofBool (anderesBundesland && erfolgreich)) imWesentlichenEntsprechend)

/-- Alle drei Voraussetzungen sind nötig. -/
theorem wr_anderes_land_faelle :
    anderesLandGleich ⟨2027, 1, 1⟩ true true .ja = some .ja ∧ anderesLandGleich ⟨2027, 1, 1⟩ false true .ja = some .nein ∧
    anderesLandGleich ⟨2027, 1, 1⟩ true false .ja = some .nein ∧ anderesLandGleich ⟨2027, 1, 1⟩ true true .nein = some .nein ∧
    anderesLandGleich ⟨2027, 1, 1⟩ true true .offen = some .offen := by decide

/-! ## Anerkennung im Rahmen der Niederlassung (§§ 17, 20) -/

/-- § 17: Für wen gilt die Anerkennung? -/
inductive Person where
  /-- Österreichische Staatsbürgerschaft, EU-Staatsangehörige (Z 1, 2). -/
  | oesterreichOderEu
  /-- Angehörige eines nach Staatsverträgen oder EU-Recht gleichzustellenden Staates, auch Drittstaatsangehörige (Z 3, 4). -/
  | gleichgestellt
  /-- Sonst. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 17 -/
def persoenlichErfasst : Person → Bool
  | .oesterreichOderEu | .gleichgestellt => true
  | .sonstige => false

/-- § 20: Ist zu genehmigen? Entweder ein Nachweis, der in einem Staat des § 16 Abs 1 Z 2 oder 3 für die Tätigkeit erforderlich ist und von dessen
Behörde stammt (Abs 1), oder, wenn der Beruf dort nicht reglementiert ist (Abs 2 Z 1), mindestens zwölf Vollzeitmonate Ausübung in den letzten
zehn Jahren samt behördlichem Nachweis der Fähigkeiten (Abs 2). -/
def genehmigungZuErteilen (stichtag : Datum) (p : Person) (nachweisErforderlichUndBehoerdlich dortReglementiert : Bool)
    (vollzeitMonateInZehnJahren : Nat) (nachweisBehoerdlich : Bool) : Option Bool :=
  inFassung stichtag <|
    persoenlichErfasst p && (nachweisErforderlichUndBehoerdlich ||
      (!dortReglementiert && decide (12 ≤ vollzeitMonateInZehnJahren) && nachweisBehoerdlich))

/-- Zwölf Monate genügen, elf nicht; ist der Beruf dort reglementiert oder fehlt der Nachweis, hilft die Praxis nicht; wer nicht erfasst ist,
bekommt auf diesem Weg nichts. -/
theorem wr_genehmigung_grenze :
    genehmigungZuErteilen ⟨2027, 1, 1⟩ .oesterreichOderEu false false 12 true = some true ∧
    genehmigungZuErteilen ⟨2027, 1, 1⟩ .oesterreichOderEu false false 11 true = some false ∧
    genehmigungZuErteilen ⟨2027, 1, 1⟩ .oesterreichOderEu false true 120 true = some false ∧
    genehmigungZuErteilen ⟨2027, 1, 1⟩ .gleichgestellt false false 12 false = some false ∧
    genehmigungZuErteilen ⟨2027, 1, 1⟩ .gleichgestellt true true 0 false = some true ∧
    genehmigungZuErteilen ⟨2027, 1, 1⟩ .sonstige true true 120 true = some false := by decide

/-! ## Ausgleichsmaßnahmen (§ 21) -/

/-- § 21 Abs 1: Darf eine Ausgleichsmaßnahme vorgeschrieben werden? Z 1: wesentlich andere Fächer; Z 2: Tätigkeiten des Tanzmeisters fehlen im
Herkunftsstaat und die Tanzlehrprüfung umfasst wesentlich andere Fächer. Nach Abs 2 dürfen Berufserfahrung und anerkanntes Lernen die
Unterschiede nicht ganz ausgleichen (`ausgeglichen`), und die Verhältnismäßigkeit ist zu wahren (Wertung). -/
def ausgleichVorschreibbar (stichtag : Datum) (andereFaecher taetigkeitFehlt pruefungAndereFaecher ausgeglichen : Bool)
    (verhaeltnismaessig : Wertung) : Option Wertung :=
  inFassung stichtag
    (Wertung.und (Wertung.ofBool ((andereFaecher || (taetigkeitFehlt && pruefungAndereFaecher)) && !ausgeglichen)) verhaeltnismaessig)

/-- § 21 Abs 1: Anpassungslehrgang höchstens drei Jahre. -/
def lehrgangDauerZulaessig (stichtag : Datum) (monate : Nat) : Option Bool :=
  inFassung stichtag (decide (monate ≤ 36))

/-- Z 2 braucht beide Merkmale; ausgeglichene Unterschiede und Unverhältnismäßigkeit schließen die Maßnahme aus; 36 Monate genügen, 37 sind zu lang. -/
theorem wr_ausgleich_faelle :
    ausgleichVorschreibbar ⟨2027, 1, 1⟩ true false false false .ja = some .ja ∧
    ausgleichVorschreibbar ⟨2027, 1, 1⟩ false true false false .ja = some .nein ∧
    ausgleichVorschreibbar ⟨2027, 1, 1⟩ false false true false .ja = some .nein ∧
    ausgleichVorschreibbar ⟨2027, 1, 1⟩ false true true false .ja = some .ja ∧
    ausgleichVorschreibbar ⟨2027, 1, 1⟩ true true true true .ja = some .nein ∧
    ausgleichVorschreibbar ⟨2027, 1, 1⟩ true false false false .nein = some .nein ∧
    ausgleichVorschreibbar ⟨2027, 1, 1⟩ true false false false .offen = some .offen ∧
    lehrgangDauerZulaessig ⟨2027, 1, 1⟩ 36 = some true ∧ lehrgangDauerZulaessig ⟨2027, 1, 1⟩ 37 = some false := by decide

/-- Wer eine vorgeschriebene Eignungsprüfung abnimmt. -/
inductive Pruefer where
  | pruefungskommission | behoerde | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 5: Innerhalb von sechs Monaten nach der Vorschreibung die Prüfungskommission, danach die Behörde. -/
def eignungspruefungZustaendig (stichtag vorgeschrieben heute : Datum) : Option Pruefer :=
  inFassung stichtag <|
    match GrundverkehrFrist.behoerdenfrist vorgeschrieben (Datum.plusMonate vorgeschrieben 6) heute with
    | .ja => .pruefungskommission
    | .nein => .behoerde
    | .offen => .offen

/-- Vorschreibung am Montag, 1. 3. 2027: am 1. 9. (Mittwoch) noch die Kommission, am 2. 9. die Behörde. Vorschreibung am 5. 3. 2027: Das
rechnerische Ende ist Sonntag, der 5. 9.; am 6. 9. ist offen, am 7. 9. die Behörde. -/
theorem wr_pruefung_zustaendig :
    eignungspruefungZustaendig ⟨2027, 9, 2⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some .pruefungskommission ∧
    eignungspruefungZustaendig ⟨2027, 9, 2⟩ ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = some .behoerde ∧
    eignungspruefungZustaendig ⟨2027, 9, 7⟩ ⟨2027, 3, 5⟩ ⟨2027, 9, 5⟩ = some .pruefungskommission ∧
    eignungspruefungZustaendig ⟨2027, 9, 7⟩ ⟨2027, 3, 5⟩ ⟨2027, 9, 6⟩ = some .offen ∧
    eignungspruefungZustaendig ⟨2027, 9, 7⟩ ⟨2027, 3, 5⟩ ⟨2027, 9, 7⟩ = some .behoerde := by decide +kernel

/-! ## Unterlagen und Berufsbezeichnung (§§ 22 Abs 4, 24) -/

/-- § 22 Abs 4: Ist die Bescheinigung bei der Vorlage nicht älter als drei Monate? -/
def bescheinigungNichtZuAlt (stichtag ausgestellt vorlage : Datum) : Option Wertung :=
  inFassung stichtag (GrundverkehrFrist.behoerdenfrist ausgestellt (Datum.plusMonate ausgestellt 3) vorlage)

/-- Ausgestellt Montag, 1. 3. 2027: am 1. 6. noch gültig, am 2. 6. nicht. -/
theorem wr_bescheinigung_grenze :
    bescheinigungNichtZuAlt ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    bescheinigungNichtZuAlt ⟨2027, 8, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein := by decide +kernel

/-- § 24: Nach der Anerkennung einer Qualifikation, die der Ausbildung nach § 9 Tanzlehrerprüfungsverordnung 1997 entspricht (Wertung), darf der
Titel „diplomierte Tanzmeisterin“ bzw. „diplomierter Tanzmeister“ geführt werden. § 24 gewährt nur: In allen anderen Fällen bleibt es `offen`, der Titel
kann auch aus § 5 Abs 1 Z 2 folgen. -/
def titelFuehren (stichtag : Datum) (anerkannt : Bool) (entspricht : Wertung) : Option Wertung :=
  inFassung stichtag (if anerkannt && entspricht == .ja then .ja else .offen)

/-- Nur die Anerkennung einer entsprechenden Qualifikation gibt ein Ja. -/
theorem wr_titel_faelle :
    titelFuehren ⟨2027, 1, 1⟩ true .ja = some .ja ∧ titelFuehren ⟨2027, 1, 1⟩ true .nein = some .offen ∧
    titelFuehren ⟨2027, 1, 1⟩ false .ja = some .offen ∧ titelFuehren ⟨2027, 1, 1⟩ true .offen = some .offen := by decide

/-! ## Dienstleistungsfreiheit (§ 25) -/

/-- § 25 Abs 2: Vorübergehender und gelegentlicher Unterricht ist in Bezug auf die Qualifikation zulässig, wenn die Person im Niederlassungsstaat
berechtigt ist und, falls der Beruf dort nicht reglementiert ist, ihn in den letzten zehn Jahren mindestens ein Jahr dort rechtmäßig ausgeübt hat
(`monateRechtmaessigInZehnJahren`) (ist die Ausbildung
reglementiert, entfällt das Jahr). Die landesgesetzlichen Vorschriften gelten daneben (Abs 3). -/
def dienstleistungZulaessig (stichtag : Datum) (vorruebergehend : Wertung) (imStaatBerechtigt berufOderAusbildungReglementiert : Bool)
    (monateRechtmaessigInZehnJahren : Nat) : Option Wertung :=
  inFassung stichtag <|
    Wertung.und vorruebergehend
      (Wertung.ofBool (imStaatBerechtigt && (berufOderAusbildungReglementiert || decide (12 ≤ monateRechtmaessigInZehnJahren))))

/-- Ohne Reglementierung zwölf Monate; mit Reglementierung keine. -/
theorem wr_dienstleistung_beispiele :
    dienstleistungZulaessig ⟨2027, 1, 1⟩ .ja true false 12 = some .ja ∧
    dienstleistungZulaessig ⟨2027, 1, 1⟩ .ja true false 11 = some .nein ∧
    dienstleistungZulaessig ⟨2027, 1, 1⟩ .ja true true 0 = some .ja ∧
    dienstleistungZulaessig ⟨2027, 1, 1⟩ .ja false true 24 = some .nein ∧
    dienstleistungZulaessig ⟨2027, 1, 1⟩ .nein true true 24 = some .nein ∧
    dienstleistungZulaessig ⟨2027, 1, 1⟩ .offen true true 24 = some .offen := by decide

end AustrianLawLean.WrTanzG.Anerkennung
