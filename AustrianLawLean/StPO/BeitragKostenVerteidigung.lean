import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.AntragFortfuehrung
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.Grundlagen.Datum

/-!
# Beitrag zu den Kosten der Verteidigung im Ermittlungsverfahren (§ 196a StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 196a (`NOR40279862`).

Das Modul rechnet, **wann der Bund dem Beschuldigten nach der Einstellung einen Beitrag zu den Kosten der Verteidigung leistet** (Abs 1: Einstellung nach § 108 oder § 190 auf Antrag), **woraus der Beitrag besteht**
(bare Auslagen und, außer bei einem Verfahrenshilfeverteidiger nach § 61 Abs 2, ein Beitrag zu den Verteidigerkosten), **wie hoch er höchstens sein darf** (6 000 Euro, bei großem Umfang um die Hälfte
mehr, bei extremem Umfang das Doppelte, Abs 2), **wann der Anspruch ausgeschlossen ist** (Abs 3), **bis wann der Antrag zu stellen ist** (Abs 4: drei Jahre nach der Verständigung, beide Enden) und **wie das
Gericht entscheidet** (Abs 4 Satz 3, Abs 5: aufschiebende Wirkung der Beschwerde). Die Brücken führen zu `StPO.Beendigung` (die Einstellung nach § 190), `StPO.AntragFortfuehrung` (Stelle der Einbringung),
`StPO.Beschluesse` (§ 87 Abs 3) und `StPO.Fristberechnung84`.

* **§ 196a StPO:**
  * § 196a Abs 1 Satz 1: „Wird ein Ermittlungsverfahren gemäß § 108 oder § 190 eingestellt, so hat der Bund dem Beschuldigten auf Antrag einen Beitrag zu den Kosten der Verteidigung zu leisten.“
  * § 196a Abs 1 Satz 2: „Der Beitrag umfasst die nötig gewesenen und vom Beschuldigten bestrittenen baren Auslagen und außer im Fall des § 61 Abs. 2 auch einen Beitrag zu den Kosten des Verteidigers, dessen sich der Beschuldigte bedient.“
  * § 196a Abs 1 Satz 3: „Der Beitrag ist unter Bedachtnahme auf den Umfang der Ermittlungen, die Komplexität der zu lösenden Tat- und Rechtsfragen und das Ausmaß des notwendigen oder zweckmäßigen Einsatzes des Verteidigers festzusetzen.“
  * § 196a Abs 1 Satz 4: „Er darf den Betrag von 6 000 Euro nicht übersteigen.“
  * § 196a Abs 2: „Das Höchstmaß des Beitrags kann bei Verfahren, die durch außergewöhnlichen Umfang oder besondere Komplexität gekennzeichnet sind, sowie im Falle der Überschreitung der Höchstdauer des Ermittlungsverfahrens (§ 108 Abs. 1) um die Hälfte überschritten und im Falle extremen Umfangs des Verfahrens auf das Doppelte erhöht werden.“
  * § 196a Abs 3 Satz 1: „Der Ersatzanspruch ist ausgeschlossen, soweit der Beschuldigte den das Verfahren begründenden Verdacht vorsätzlich herbeigeführt hat oder das Verfahren lediglich deshalb beendet worden ist, weil die Ermächtigung zur Strafverfolgung zurückgenommen worden ist.“
  * § 196a Abs 3 Satz 2: „Der Ersatzanspruch steht auch dann nicht zu, wenn die Strafbarkeit aus Gründen entfällt, die erst nach Beginn des Strafverfahrens eingetreten sind.“
  * § 196a Abs 4 Satz 1: „Der Antrag ist bei sonstigem Ausschluss innerhalb von drei Jahren nach der Verständigung von der Einstellung des Ermittlungsverfahrens (§ 194) bei der Staatsanwaltschaft einzubringen.“
  * § 196a Abs 4 Satz 2: „Die Staatsanwaltschaft hat den Antrag mit einer allfälligen Stellungnahme an das Gericht weiterzuleiten.“
  * § 196a Abs 4 Satz 3: „Unzulässige oder verspätete Anträge hat das Gericht zurückzuweisen, im Übrigen jedoch in der Sache zu entscheiden.“
  * § 196a Abs 5: „Einer rechtzeitig eingebrachten Beschwerde gegen einen Beschluss, mit dem über den Antrag entschieden worden ist, kommt aufschiebende Wirkung zu.“
  * § 196a Abs 6: „Weitergehende Rechte des Beschuldigten nach diesem Bundesgesetz, dem Amtshaftungsgesetz, BGBl. Nr. 20/1949, und dem Strafrechtlichen Entschädigungsgesetz 2005, BGBl. I Nr. 125/2004, bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text): § 196a: 0 Treffer. Das heißt nur, dass unter der Norm „StPO §196a“ im RIS (Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit‘ in Abs 3 Satz 1:** Der Ausschluss gilt nur ‚soweit‘ der Beschuldigte den Verdacht vorsätzlich herbeigeführt hat; bei mehreren Verdachtsmomenten ist ein Teilausschluss denkbar. Das Modell rechnet den Ausschluss für das ganze Verfahren (Eingabe: der Verdacht, der das Verfahren begründet, wurde vorsätzlich herbeigeführt); die Aufteilung nach Verdachtsmomenten ist nicht gerechnet.
* **Beginn der Dreijahresfrist (Abs 4 Satz 1):** ‚Nach der Verständigung von der Einstellung‘: Der Tag der Verständigung zählt nicht mit (§ 84 Abs 1 Z 3); wurde der Beschuldigte nicht verständigt, beginnt die Frist nicht, der Ausschluss ‚bei sonstigem Ausschluss‘ greift dann nicht (`nichtGeregelt`).
* **Verschiebung des Fristendes (Abs 4 Satz 1):** Der Text nennt die Dauer nach Jahren eine ‚Frist‘, sagt aber nicht, ob § 84 Abs 1 Z 5 sie verschiebt; das Ergebnis führt beide Enden.
* **‚Außer im Fall des § 61 Abs 2‘ (Abs 1 Satz 2):** Der Beitrag zu den Verteidigerkosten ist bei einem nach § 61 Abs 2 beigegebenen Verteidiger ausgenommen; ob die baren Auslagen daneben bleiben, sagt der Satz (sie bestehen weiter).
* **Wirkung der Erhöhung (Abs 2):** Die Erhöhung ist eine Ermächtigung (‚kann … überschritten … werden‘); die Höhe im Einzelfall folgt der Bemessung nach Abs 1 Satz 3 (Eingabe).

## Befunde

* **Anspruch (`anspruch_beitrag_beispiele`):** Einstellung nach § 190 oder § 108 und Antrag; ohne Antrag oder bei anderer Einstellung nichts Geregeltes.
* **Bestandteile und Höhe (`bestandteile_beispiele`, `hoechstmass_beispiele`, `beitrag_ueber_grundbetrag_nur_mit_erhoehung`):** Bare Auslagen immer, der Verteidigerbeitrag nicht beim Verfahrenshilfeverteidiger; höchstens 6 000 Euro, 9 000 Euro bei außergewöhnlichem Umfang, besonderer Komplexität oder überschrittener Höchstdauer, 12 000 Euro bei extremem Umfang; ein Beitrag über 6 000 Euro setzt einen Erhöhungsgrund des Abs 2 voraus (bewiesen: `beitrag_ueber_grundbetrag_nur_mit_erhoehung`).
* **Ausschluss (`ausschluss_beitrag_beispiele`):** Vorsätzlich herbeigeführter Verdacht, Beendigung nur wegen zurückgenommener Ermächtigung oder Wegfall der Strafbarkeit nach Beginn des Verfahrens nehmen den Anspruch.
* **Antrag und Entscheidung (`antrag_frist_beitrag_beispiele`, `entscheidung_beitrag_beispiele`):** Drei Jahre nach der Verständigung bei der Staatsanwaltschaft; weiterleiten, Gericht weist unzulässige oder verspätete Anträge zurück, entscheidet sonst in der Sache; die Beschwerde hat aufschiebende Wirkung (Brücke zu § 87 Abs 3).

**Annahmen:** Alle Wertungen sind Eingaben. Der Kalender ist ein Parameter (`Grundlagen.Fristende.argKalender`); Daten sind Kalendertage (`Datum.gueltig`). Beträge sind in Cent.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 55 Mutanten, 52 gültig, 47 getötet, 5 überlebt, 3 ungültig. Die 5 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig) sowie `600000 + 600001 / 2` (ganzzahlige Division, gleicher Wert).

## Nicht modelliert

* @nicht-modelliert p196a/abs6: Vorbehalt zugunsten weitergehender Rechte nach der StPO, dem Amtshaftungsgesetz und dem Strafrechtlichen Entschädigungsgesetz 2005; der Satz ordnet keine eigene Rechtsfolge an und ist deshalb ohne Rechenregel.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 196a StPO | `anspruch_beitrag_beispiele`, `bestandteile_beispiele`, `hoechstmass_beispiele`, `beitrag_ueber_grundbetrag_nur_mit_erhoehung`, `ausschluss_beitrag_beispiele`, `antrag_frist_beitrag_beispiele`, `entscheidung_beitrag_beispiele`

namespace AustrianLawLean.StPO.BeitragKostenVerteidigung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1: Anspruch, Bestandteile, Höhe -/

/-- § 196a Abs 1 Satz 1: Wird ein Ermittlungsverfahren gemäß § 108 (durch das Gericht) oder gemäß § 190 eingestellt, hat der Bund dem Beschuldigten auf Antrag einen Beitrag zu leisten. Hinreichend: Einstellung nach § 108 oder § 190 (Brücke zu `Beendigung.Ausgang.einstellung190`) und Antrag ergeben `besteht`; sonst `nichtGeregelt` (die Einstellung nach § 191 oder § 192 nennt die Bestimmung nicht, weitergehende Rechte siehe Abs 6).
    * @key p196a/abs1/satz1 -/
def anspruch (a : Beendigung.Ausgang) (eingestelltNachParagraph108 : Bool) (antragGestellt : Bool) : Ausgang :=
  if (eingestelltNachParagraph108 = true ∨ a = .einstellung190) ∧ antragGestellt = true then .besteht else .nichtGeregelt

/-- Die Bestandteile des Beitrags (Abs 1 Satz 2). -/
inductive Bestandteil where
  /-- Die nötig gewesenen und vom Beschuldigten bestrittenen baren Auslagen. -/
  | bareAuslagen
  /-- Ein Beitrag zu den Kosten des Verteidigers, dessen sich der Beschuldigte bedient. -/
  | verteidigerkosten
  deriving DecidableEq, Repr

/-- § 196a Abs 1 Satz 2: Der Beitrag umfasst die nötig gewesenen und vom Beschuldigten bestrittenen baren Auslagen (Wertung: nötig gewesen) und, außer im Fall des § 61 Abs 2 (Verfahrenshilfeverteidiger), auch einen Beitrag zu den Kosten des Verteidigers, dessen sich der Beschuldigte bedient.
    * @key p196a/abs1/satz2 -/
def umfasst (b : Bestandteil) (noetigGewesenUndBestritten : Wertung) (verteidigerBeigezogen verteidigerNachParagraph61Abs2 : Bool) : Ausgang :=
  match b with
  | .bareAuslagen => vonWertungAusloesend noetigGewesenUndBestritten
  | .verteidigerkosten =>
    if verteidigerNachParagraph61Abs2 then .ausgeschlossen
    else if verteidigerBeigezogen then .besteht else .nichtGeregelt

/-- Das Höchstmaß des Beitrags: der Grundbetrag (6 000 Euro, Abs 1 Satz 4), um die Hälfte erhöht (Abs 2) oder verdoppelt (Abs 2, extremer Umfang). -/
inductive Hoechstmass where
  | grundbetrag
  | eineinhalbfach
  | doppelt
  deriving DecidableEq, Repr

/-- Der Höchstbetrag in Cent: 6 000 Euro, 9 000 Euro, 12 000 Euro.
    * @key p196a/abs1/satz4 -/
def hoechstmassCent : Hoechstmass → Nat
  | .grundbetrag => 600000
  | .eineinhalbfach => 600000 + 600000 / 2
  | .doppelt => 2 * 600000

/-- § 196a Abs 2: Das Höchstmaß kann bei Verfahren, die durch außergewöhnlichen Umfang oder besondere Komplexität gekennzeichnet sind, sowie bei Überschreitung der Höchstdauer des Ermittlungsverfahrens (§ 108 Abs 1) um die Hälfte überschritten und bei extremem Umfang auf das Doppelte erhöht werden. Ermächtigung (`besteht`), wenn die Voraussetzung vorliegt; sonst `nichtGeregelt`; der Grundbetrag steht immer zu (`besteht`).
    * @key p196a/abs2 -/
def erhoehungMoeglich (h : Hoechstmass) (aussergewoehnlicherUmfang besondereKomplexitaet hoechstdauerUeberschritten extremerUmfang : Wertung) : Ausgang :=
  match h with
  | .grundbetrag => .besteht
  | .eineinhalbfach => vonWertungHinreichend (Wertung.oder (Wertung.oder aussergewoehnlicherUmfang besondereKomplexitaet) hoechstdauerUeberschritten)
  | .doppelt => vonWertungHinreichend extremerUmfang

/-- Das Höchstmaß, das nach den Wertungen sicher gilt: das Doppelte (12 000 Euro), wenn extremer Umfang des Verfahrens feststeht (Abs 2), die Hälfte mehr (9 000 Euro), wenn außergewöhnlicher Umfang, besondere Komplexität oder überschrittene Höchstdauer feststeht, sonst der Grundbetrag (6 000 Euro, Abs 1 Satz 4). Bleibt eine Voraussetzung offen, gilt sicher nur das niedrigere Höchstmaß (`erhoehungMoeglich` ist dann `offen`, nicht `besteht`).
    * @key p196a/abs1/satz4
    * @key p196a/abs2 -/
def sicheresHoechstmass (aussergewoehnlicherUmfang besondereKomplexitaet hoechstdauerUeberschritten extremerUmfang : Wertung) : Hoechstmass :=
  if erhoehungMoeglich .doppelt aussergewoehnlicherUmfang besondereKomplexitaet hoechstdauerUeberschritten extremerUmfang = .besteht then .doppelt
  else if erhoehungMoeglich .eineinhalbfach aussergewoehnlicherUmfang besondereKomplexitaet hoechstdauerUeberschritten extremerUmfang = .besteht then .eineinhalbfach
  else .grundbetrag

/-- § 196a Abs 1 Satz 3 und 4 mit Abs 2: Der Beitrag ist unter Bedachtnahme auf den Umfang der Ermittlungen, die Komplexität der Tat- und Rechtsfragen und das Ausmaß des notwendigen oder zweckmäßigen Einsatzes des Verteidigers festzusetzen (das Ergebnis dieser Bemessung ist die Eingabe in Cent) und darf das Höchstmaß nicht übersteigen. Das Höchstmaß folgt den Wertungen des Abs 2 (`sicheresHoechstmass`): Ohne außergewöhnlichen Umfang, besondere Komplexität, überschrittene Höchstdauer oder extremen Umfang ist es der Grundbetrag, der Beitrag lässt sich nicht über 6 000 Euro festsetzen.
    * @key p196a/abs1/satz3 -/
def beitragFestgesetzt (bemessen : Nat) (aussergewoehnlicherUmfang besondereKomplexitaet hoechstdauerUeberschritten extremerUmfang : Wertung) : Nat :=
  min bemessen (hoechstmassCent (sicheresHoechstmass aussergewoehnlicherUmfang besondereKomplexitaet hoechstdauerUeberschritten extremerUmfang))

/-- Befund (§ 196a Abs 1 Satz 4, Abs 2): Ein festgesetzter Beitrag über dem Grundbetrag von 6 000 Euro setzt voraus, dass die Erhöhung um die Hälfte oder auf das Doppelte nach Abs 2 möglich ist (`erhoehungMoeglich` ergibt `besteht`); ohne diese Voraussetzung (und bei offener) bleibt er beim Grundbetrag. -/
theorem beitrag_ueber_grundbetrag_nur_mit_erhoehung (bemessen : Nat) (a b c d : Wertung)
    (h : 600000 < beitragFestgesetzt bemessen a b c d) :
    erhoehungMoeglich .eineinhalbfach a b c d = .besteht ∨ erhoehungMoeglich .doppelt a b c d = .besteht := by
  unfold beitragFestgesetzt sicheresHoechstmass at h
  split at h
  · rename_i hd
    exact Or.inr hd
  · split at h
    · rename_i _ he
      exact Or.inl he
    · simp only [hoechstmassCent] at h
      omega

/-! ## Abs 3: Ausschluss -/

/-- § 196a Abs 3: Der Ersatzanspruch ist ausgeschlossen, soweit der Beschuldigte den das Verfahren begründenden Verdacht vorsätzlich herbeigeführt hat oder das Verfahren lediglich deshalb beendet worden ist, weil die Ermächtigung zur Strafverfolgung zurückgenommen worden ist (Satz 1); er steht auch nicht zu, wenn die Strafbarkeit aus Gründen entfällt, die erst nach Beginn des Strafverfahrens eingetreten sind (Satz 2). Trifft einer der Gründe zu (`ja`), ist der Anspruch `ausgeschlossen`; trifft keiner zu, bleibt es bei der Grundlage; offen bleibt offen.
    * @key p196a/abs3/satz1
    * @key p196a/abs3/satz2 -/
def ersatzanspruch (grundlage : Ausgang) (vorsaetzlichHerbeigefuehrt : Wertung) (nurWegenZuruecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachBeginn : Bool) : Ausgang :=
  match Wertung.oder (Wertung.oder vorsaetzlichHerbeigefuehrt (Wertung.ofBool nurWegenZuruecknahmeDerErmaechtigungBeendet)) (Wertung.ofBool strafbarkeitEntfaelltNachBeginn) with
  | .ja => .ausgeschlossen
  | .nein => grundlage
  | .offen => .offen

/-! ## Abs 4 und 5: Antrag, Entscheidung, Beschwerde -/

/-- Das Ende der Antragsfrist: drei Jahre nach der Verständigung von der Einstellung (§ 194), rechnerisch der Tag gleicher Zahl (`Datum.plusJahre`); ob § 84 Abs 1 Z 5 das Ende verschiebt, sagt der Text nicht, das Ergebnis führt beide Enden. Die Verständigung ist ein Kalendertag.
    * @key p196a/abs4/satz1 -/
def antragsfristEnde (k : Fristkalender) (verstaendigung : { d : Datum // d.gueltig = true }) : Ende :=
  endeMitOderOhneVerschiebung k (verstaendigung.val.plusJahre 3).toTag

/-- § 196a Abs 4 Satz 1: Der Antrag ist bei sonstigem Ausschluss innerhalb von drei Jahren nach der Verständigung bei der Staatsanwaltschaft einzubringen. Notwendige Bedingung: Verspätet ist `ausgeschlossen`; rechtzeitig bei der Staatsanwaltschaft ist `besteht`, bei einer anderen Stelle sagt der Satz zur Folge nichts (`nichtGeregelt`, Brücke zu `AntragFortfuehrung.einbringungsstelle`); wurde nicht verständigt, beginnt die Frist nicht (`nichtGeregelt`); zwischen den Enden offen.
    * @key p196a/abs4/satz1 -/
def antragEingebracht (k : Fristkalender) (verstaendigung : Option { d : Datum // d.gueltig = true }) (stelle : Stelle) (heute : Tag) : Ausgang :=
  match verstaendigung with
  | none => .nichtGeregelt
  | some v =>
    match (antragsfristEnde k v).rechtzeitig heute with
    | .nein => .ausgeschlossen
    | .offen => .offen
    | .ja => AntragFortfuehrung.einbringungsstelle stelle

/-- § 196a Abs 4 Satz 2: Die Staatsanwaltschaft hat den Antrag mit einer allfälligen Stellungnahme an das Gericht weiterzuleiten (Pflicht, sobald ein Antrag vorliegt).
    * @key p196a/abs4/satz2 -/
def weiterzuleiten (antragEingelangt : Bool) : Ausgang := if antragEingelangt then .besteht else .nichtGeregelt

/-- Der Ausspruch des Gerichts über den Antrag. -/
inductive Ausspruch where
  | zurueckweisung
  | sachentscheidung
  deriving DecidableEq, Repr

/-- § 196a Abs 4 Satz 3: Unzulässige oder verspätete Anträge hat das Gericht zurückzuweisen, im Übrigen jedoch in der Sache zu entscheiden: Ist der Antrag unzulässig oder verspätet, ergeht die Zurückweisung (`besteht`), nicht die Sachentscheidung (`ausgeschlossen`); sonst umgekehrt; offen bleibt offen.
    * @key p196a/abs4/satz3 -/
def entscheidungUeberAntrag (a : Ausspruch) (unzulaessig verspaetet : Wertung) : Ausgang :=
  match a with
  | .zurueckweisung => vonWertungAusloesend (Wertung.oder unzulaessig verspaetet)
  | .sachentscheidung => vonWertungAusloesend (Wertung.nicht (Wertung.oder unzulaessig verspaetet))

/-- § 196a Abs 5: Einer rechtzeitig eingebrachten Beschwerde gegen einen Beschluss, mit dem über den Antrag entschieden worden ist, kommt aufschiebende Wirkung zu (§ 87 Abs 3: die Anordnung ist ausdrücklich). Rechtzeitig und gegen einen solchen Beschluss: `besteht`; sonst `nichtGeregelt`.
    * @key p196a/abs5 -/
def aufschiebendeWirkungDerBeschwerde (rechtzeitigEingebracht gegenBeschlussUeberDenAntrag : Bool) : Ausgang :=
  if rechtzeitigEingebracht && gegenBeschlussUeberDenAntrag then .besteht else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zum Anspruch: Die Einstellung nach § 190 (Brücke zu `Beendigung.ausgang`) oder § 108 mit Antrag begründet den Anspruch; ohne Antrag oder bei einer Einstellung nach § 191 oder § 192 ist nichts geregelt. -/
theorem anspruch_beitrag_beispiele :
    anspruch (Beendigung.ausgang { rechtlichUnzulaessig := true } false false { drohung := .freiheitsstrafeMonate 0 6 }) false true = .besteht ∧
    anspruch .einstellung191 true true = .besteht ∧
    anspruch .einstellung190 false false = .nichtGeregelt ∧
    anspruch .einstellung191 false true = .nichtGeregelt ∧
    anspruch .einstellung192 false true = .nichtGeregelt ∧
    anspruch .diversion false true = .nichtGeregelt := by
  decide

/-- Beispiele zu den Bestandteilen: Bare Auslagen nach Wertung; der Verteidigerbeitrag nur bei beigezogenem Verteidiger und nicht beim Verfahrenshilfeverteidiger. -/
theorem bestandteile_beispiele :
    umfasst .bareAuslagen .ja false false = .besteht ∧
    umfasst .bareAuslagen .nein false false = .ausgeschlossen ∧
    umfasst .bareAuslagen .offen false false = .offen ∧
    umfasst .verteidigerkosten .ja true false = .besteht ∧
    umfasst .verteidigerkosten .ja false false = .nichtGeregelt ∧
    umfasst .verteidigerkosten .ja true true = .ausgeschlossen ∧
    umfasst .bareAuslagen .ja true true = .besteht := by
  decide

/-- Beispiele zum Höchstmaß: 6 000, 9 000 und 12 000 Euro in Cent; die Erhöhung um die Hälfte bei außergewöhnlichem Umfang, besonderer Komplexität oder überschrittener Höchstdauer (jeder Grund genügt), die Verdoppelung nur bei extremem Umfang; der festgesetzte Beitrag wird auf das jeweils geltende Höchstmaß gekappt (ohne Erhöhungsgrund auf 6 000 Euro, bei offener Voraussetzung auf das niedrigere Höchstmaß). -/
theorem hoechstmass_beispiele :
    hoechstmassCent .grundbetrag = 600000 ∧
    hoechstmassCent .eineinhalbfach = 900000 ∧
    hoechstmassCent .doppelt = 1200000 ∧
    erhoehungMoeglich .eineinhalbfach .ja .nein .nein .nein = .besteht ∧
    erhoehungMoeglich .eineinhalbfach .nein .ja .nein .nein = .besteht ∧
    erhoehungMoeglich .eineinhalbfach .nein .nein .ja .nein = .besteht ∧
    erhoehungMoeglich .eineinhalbfach .nein .nein .nein .ja = .nichtGeregelt ∧
    erhoehungMoeglich .doppelt .ja .ja .ja .nein = .nichtGeregelt ∧
    erhoehungMoeglich .doppelt .nein .nein .nein .ja = .besteht ∧
    erhoehungMoeglich .doppelt .nein .nein .nein .offen = .offen ∧
    erhoehungMoeglich .grundbetrag .nein .nein .nein .nein = .besteht ∧
    beitragFestgesetzt 700000 .nein .nein .nein .nein = 600000 ∧
    beitragFestgesetzt 700000 .ja .nein .nein .nein = 700000 ∧
    beitragFestgesetzt 1000000 .nein .nein .ja .nein = 900000 ∧
    beitragFestgesetzt 700000 .offen .nein .nein .nein = 600000 ∧
    beitragFestgesetzt 1300000 .nein .nein .nein .ja = 1200000 ∧
    beitragFestgesetzt 1300000 .ja .ja .ja .nein = 900000 := by
  decide

/-- Beispiele zum Ausschluss: ohne Ausschlussgrund bleibt es beim Anspruch; vorsätzlich herbeigeführter Verdacht, Beendigung nur wegen zurückgenommener Ermächtigung und Wegfall der Strafbarkeit nach Beginn nehmen ihn; offen bleibt offen. -/
theorem ausschluss_beitrag_beispiele :
    ersatzanspruch .besteht .nein false false = .besteht ∧
    ersatzanspruch .besteht .ja false false = .ausgeschlossen ∧
    ersatzanspruch .besteht .nein true false = .ausgeschlossen ∧
    ersatzanspruch .besteht .nein false true = .ausgeschlossen ∧
    ersatzanspruch .besteht .offen false false = .offen ∧
    ersatzanspruch .nichtGeregelt .nein false false = .nichtGeregelt := by
  decide

/-- Beispiele zur Antragsfrist (Kalender `argKalender .offen`): Verständigung am Donnerstag, 10. Dezember 2026: Ende nach drei Jahren am Montag, 10. Dezember 2029 (Werktag, steht fest); am letzten Tag bei der Staatsanwaltschaft rechtzeitig, einen Tag später ausgeschlossen, bei einer anderen Stelle nichts geregelt; Verständigung am Dienstag, 8. Dezember 2026: rechnerisches Ende Samstag, 8. Dezember 2029, nach Z 5 Montag, 10. Dezember 2029, dazwischen offen; ohne Verständigung beginnt keine Frist. -/
theorem antrag_frist_beitrag_beispiele :
    antragsfristEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ = .am (tagNr 2029 12 10) ∧
    antragEingebracht (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) .staatsanwaltschaft (tagNr 2029 12 10) = .besteht ∧
    antragEingebracht (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) .staatsanwaltschaft (tagNr 2029 12 11) = .ausgeschlossen ∧
    antragEingebracht (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) .gericht (tagNr 2029 12 10) = .nichtGeregelt ∧
    antragsfristEnde (argKalender .offen) ⟨⟨2026, 12, 8⟩, by decide⟩ = .offen (tagNr 2029 12 8) (tagNr 2029 12 10) ∧
    antragEingebracht (argKalender .offen) (some ⟨⟨2026, 12, 8⟩, by decide⟩) .staatsanwaltschaft (tagNr 2029 12 9) = .offen ∧
    antragEingebracht (argKalender .offen) none .staatsanwaltschaft (tagNr 2040 1 1) = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zur Entscheidung: Weiterleitung nach Eingang; unzulässige oder verspätete Anträge zurückgewiesen, sonst in der Sache entschieden; die Beschwerde hat aufschiebende Wirkung, die § 87 Abs 3 nur bei ausdrücklicher Anordnung zulässt (Brücke zu `Beschluesse.aufschiebendeWirkung`). -/
theorem entscheidung_beitrag_beispiele :
    weiterzuleiten true = .besteht ∧
    weiterzuleiten false = .nichtGeregelt ∧
    entscheidungUeberAntrag .zurueckweisung .ja .nein = .besteht ∧
    entscheidungUeberAntrag .zurueckweisung .nein .ja = .besteht ∧
    entscheidungUeberAntrag .zurueckweisung .nein .nein = .ausgeschlossen ∧
    entscheidungUeberAntrag .sachentscheidung .nein .nein = .besteht ∧
    entscheidungUeberAntrag .sachentscheidung .ja .nein = .ausgeschlossen ∧
    entscheidungUeberAntrag .sachentscheidung .offen .nein = .offen ∧
    aufschiebendeWirkungDerBeschwerde true true = .besteht ∧
    aufschiebendeWirkungDerBeschwerde false true = .nichtGeregelt ∧
    Beschluesse.aufschiebendeWirkung .ja = .nichtGeregelt ∧
    Beschluesse.aufschiebendeWirkung .nein = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.BeitragKostenVerteidigung
