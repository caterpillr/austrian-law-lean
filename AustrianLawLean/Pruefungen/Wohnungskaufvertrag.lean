import AustrianLawLean.ABGB.Kauf
import AustrianLawLean.GBG.Eintragung

/-!
# Prüfung 5: Kaufvertrag über eine Eigentumswohnung (ABGB §§ 1053 ff, GBG §§ 26 ff)

Frei erfundener Muster-Entwurf eines Kaufvertrags über eine Eigentumswohnung, zweistufig geprüft:
Stufe 1 gegen das Zivilrecht (Kaufvertrag als Titel: ABGB §§ 1053, 1054, 1055), Stufe 2 gegen die
Pflichtinhalte für die Verbücherung (GBG §§ 26, 27, 31, 32, 33). Der Prüfer weist nicht nur
„gültig/ungültig“ aus, sondern drei verschiedene Befunde:
* Der Vertrag ist als Titel gültig und die Urkunde taugt für die Einverleibung
  (`.verbuecherungsfaehig`).
* Der Vertrag ist als Titel gültig, aber die Urkunde taugt nicht für die Einverleibung; die Käuferin
  hat dann nur den Anspruch, nicht das Eigentum, und die Mängel werden einzeln genannt
  (`.titelGueltigNichtVerbuecherbar`).
* Der Kaufvertrag selbst ist ungültig (etwa unbestimmter Kaufpreis; `.kaufvertragUngueltig`).

## Geprüftes Musterdokument (frei erfunden)

„Kaufvertrag“ zwischen Anna Mustermann (Verkäuferin, geboren 12. 3. 1971, Wien) und Ben Beispiel
(Käufer, geboren 5. 9. 1990, Graz), ausgefertigt in Wien am 4. Dezember 2026:
* **Vertragsparteien:** Name, Anschrift und Geburtsdatum beider Parteien (GBG § 27 Abs 2).
* **Kaufgegenstand:** Eigentumswohnung Top 12 der Liegenschaft EZ 1234, KG Landstraße, Grundstück
  Nr. 567 (GBG § 32 Abs 1 lit a).
* **Kaufpreis:** 300 000 Euro in Geld, fällig Zug um Zug (ABGB §§ 1053, 1054, 1062).
* **Aufsandungserklärung:** „Die Verkäuferin erteilt ihre ausdrückliche Einwilligung, dass auf Grund
  dieses Vertrags ob der Liegenschaft EZ 1234 das Eigentumsrecht für den Käufer einverleibt wird“
  (GBG § 32 Abs 1 lit b).
* **Unterschriften:** beider Parteien, notariell beglaubigt, im Beglaubigungsvermerk jeweils mit
  Geburtsdatum (GBG § 31 Abs 1).

## Vollständigkeit

Die Pflichtinhalte, die die Urkunde für die Einverleibung braucht, sind in `Eintragung.Mangel` zu
zehn Mängeln ausformuliert; hier kommen die Vertragsparteien, der Kaufgegenstand, der Kaufpreis, die
Aufsandungserklärung und die Beglaubigung als Felder des Entwurfs vor. `pruefe` bildet sie auf
`Eintragung.Urkunde` und `Kauf.Kaufvertrag` ab.

## Rechtskonformität

Der Vertrag selbst ist nach dem Modell an keine Form gebunden; die Form der Urkunde für die
Verbücherung ist Voraussetzung der Einverleibung, nicht der Gültigkeit des Titels. Daher kann ein
unbeglaubigter Kaufvertrag gültig sein und trotzdem nicht zum Eigentum führen
(`unbeglaubigt_gueltig_aber_nicht_einverleibbar`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in `ABGB.Kauf` und
`GBG.Eintragung`: ABGB §§ 431 (`NOR12018158`), 432 (`NOR12018159`), 1053 (`NOR12018782`), 1054
(`NOR12018783`), 1055 (`NOR12018784`), 1062 (`NOR12018791`); GBG §§ 26 (`NOR12025542`), 27
(`NOR40138273`), 31 (`NOR40204928`), 32 (`NOR12025548`), 33 (`NOR40173191`). Rechtssätze:
OGH RS0010950 (die Aufsandungserklärung ist Teil des Konsensualvertrags), RS0060642 (bei
verbleibenden Zweifeln, ob eine ausdrückliche Aufsandungserklärung vorhanden ist, ist abzuweisen).

## Nicht modelliert

* **Lastenfreistellung** (Löschung bestehender Hypotheken und Pfandrechte der Verkäuferin vor oder bei
  der Einverleibung), **Treuhandabwicklung** (Notar oder Rechtsanwalt hält den Kaufpreis bis zur
  Einverleibung), Zahlungsplan, Übergabe, Gewährleistung, Wohnungseigentum (WEG: Wohnungseigentumsvertrag,
  Zusage), Genehmigungen (Grundverkehr, Pflegschaftsgericht), Steuern und Gebühren (siehe `GrEStG`,
  `GGG`), Rangordnung (siehe `GBG.Rangordnung`).
* Der Kaufvertrag über beglaubigte Privaturkunden hinaus: Notariatsakt als Urkundenart ist nur
  als Parameter vorhanden. Ausländische Urkunden und Vollmachten (§ 31 Abs 3 bis 6).
* Die „Form“ nach § 26 Abs 1 GBG und die allgemeine Gültigkeit nach den Regeln über Verträge
  (Geschäftsfähigkeit, Einigung, Verkehrsfähigkeit) sind Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Pruefungen.Wohnungskaufvertrag

open ABGB GBG

/-- Eine Vertragspartei: Bezeichnung und Geburtsdatum (GBG § 27 Abs 2, bei natürlichen Personen). -/
structure Partei where
  /-- Name und Anschrift, unverwechselbar bezeichnet. -/
  bezeichnet : Bool
  /-- Geburtsdatum angegeben. -/
  geburtsdatum : Bool
  deriving DecidableEq, Repr

/-- Der zu prüfende Entwurf eines Kaufvertrags über eine Eigentumswohnung. -/
structure Entwurf where
  /-- Die Verkäuferin. -/
  verkaeuferin : Partei
  /-- Der Käufer. -/
  kaeufer : Partei
  /-- Die Wohnung genau bezeichnet (Einlagezahl, Katastralgemeinde, Grundstück; GBG § 32 Abs 1 lit a). -/
  liegenschaftBezeichnet : Bool
  /-- Der Kaufpreis (ABGB §§ 1054, 1055). -/
  kaufpreis : Kauf.Kaufpreis
  /-- Allgemeine Gültigkeit nach den Regeln über Verträge (ABGB § 1054 Satz 1). -/
  allgemeineGueltigkeit : Bool
  /-- Form der Urkunde gültig (GBG § 26 Abs 1). -/
  formGueltig : Bool
  /-- Ort, Tag, Monat und Jahr der Ausfertigung (GBG § 27 Abs 3). -/
  ortUndDatum : Bool
  /-- Ausdrückliche Einwilligung der Verkäuferin in die Einverleibung (GBG § 32 Abs 1 lit b). -/
  aufsandungserklaerung : Bool
  /-- Öffentliche Urkunde oder Privaturkunde. -/
  art : Eintragung.Urkundenart
  /-- Beglaubigung der Unterschriften (GBG § 31 Abs 1). -/
  beglaubigung : Eintragung.Beglaubigung
  /-- Beglaubigungsvermerk mit Geburtsdatum (GBG § 31 Abs 1). -/
  vermerkMitGeburtsdatum : Bool
  /-- Keine sichtbaren Mängel, geheftet, einwandfrei lesbar (GBG § 27 Abs 1). -/
  ordentlich : Bool
  deriving DecidableEq, Repr

/-- Der Kaufvertrag als Titel (ABGB §§ 1053, 1054): unbewegliche Sache. -/
def Entwurf.kaufvertrag (e : Entwurf) : Kauf.Kaufvertrag :=
  { sachart := .unbeweglich, preis := e.kaufpreis, allgemeineGueltigkeit := e.allgemeineGueltigkeit }

/-- Die Urkunde im Sinne von `Eintragung.Urkunde`: Die Personen sind bezeichnet, wenn beide
    Parteien mit Namen und Geburtsdatum genannt sind; der Rechtsgrund ist gültig, wenn der Kaufvertrag
    als Titel gültig ist. -/
def Entwurf.urkunde (e : Entwurf) : Eintragung.Urkunde where
  art := e.art
  formGueltig := e.formGueltig
  rechtsgrundGueltig := e.kaufvertrag.titelGueltig
  ohneSichtbareMaengel := e.ordentlich
  lesbar := e.ordentlich
  personenBezeichnet := e.verkaeuferin.bezeichnet && e.verkaeuferin.geburtsdatum &&
    e.kaeufer.bezeichnet && e.kaeufer.geburtsdatum
  ortUndDatum := e.ortUndDatum
  beglaubigung := e.beglaubigung
  vermerkMitGeburtsdatum := e.vermerkMitGeburtsdatum
  behoerdlicheGenehmigung := false
  liegenschaftBezeichnet := e.liegenschaftBezeichnet
  aufsandungserklaerung := e.aufsandungserklaerung

/-- Gründe, aus denen der Kaufvertrag selbst ungültig ist (§ 1054). -/
inductive Ungueltig where
  /-- Der Kaufpreis besteht nicht in Geld (§ 1054 Satz 2; bei Sachleistung kommt Tausch oder
      gemischter Vertrag nach § 1055 in Betracht). -/
  | kaufpreisNichtInGeld
  /-- Der Kaufpreis ist unbestimmt. -/
  | kaufpreisUnbestimmt
  /-- Der Kaufpreis ist gesetzwidrig. -/
  | kaufpreisGesetzwidrig
  /-- Ein sonstiger Mangel nach den Regeln über Verträge (§ 1054 Satz 1). -/
  | sonstigerMangel
  deriving DecidableEq, Repr

/-- Befund der Prüfung. -/
inductive Befund where
  /-- Der Vertrag ist ein gültiger Titel, und die Urkunde taugt für die Einverleibung. -/
  | verbuecherungsfaehig
  /-- Der Vertrag ist ein gültiger Titel (Anspruch auf Eigentumsverschaffung), aber die Urkunde
      taugt nicht für die Einverleibung: Mängel nach GBG. -/
  | titelGueltigNichtVerbuecherbar (maengel : List Eintragung.Mangel)
  /-- Kein gültiger Kaufvertrag. -/
  | kaufvertragUngueltig (grund : Ungueltig)
  deriving DecidableEq, Repr

/-- Stufe 1: Ist der Kaufvertrag ein gültiger Titel (§ 1053, § 1054)? `some g` nennt den ersten
    Grund der Ungültigkeit. -/
def pruefeTitel (e : Entwurf) : Option Ungueltig :=
  if !e.kaufpreis.inGeld then some .kaufpreisNichtInGeld
  else if !e.kaufpreis.bestimmt then some .kaufpreisUnbestimmt
  else if !e.kaufpreis.gesetzmaessig then some .kaufpreisGesetzwidrig
  else if !e.allgemeineGueltigkeit then some .sonstigerMangel
  else none

/-- Zweistufige Prüfung. -/
def pruefe (e : Entwurf) : Befund :=
  match pruefeTitel e with
  | some g => .kaufvertragUngueltig g
  | none =>
    let m := Eintragung.maengel e.urkunde
    if m.isEmpty then .verbuecherungsfaehig else .titelGueltigNichtVerbuecherbar m

/-- Befund: `pruefeTitel` und `Kaufvertrag.titelGueltig` stimmen überein. -/
theorem pruefeTitel_gdw (e : Entwurf) : pruefeTitel e = none ↔ e.kaufvertrag.titelGueltig = true := by
  simp only [pruefeTitel, Entwurf.kaufvertrag, Kauf.Kaufvertrag.titelGueltig, Kauf.Kaufpreis.zulaessig]
  cases e.kaufpreis.inGeld <;> cases e.kaufpreis.bestimmt <;> cases e.kaufpreis.gesetzmaessig <;>
    cases e.allgemeineGueltigkeit <;> simp

/-- Befund: Verbücherungsfähig ist der Entwurf genau dann, wenn der Titel gültig und die Urkunde
    einverleibungsfähig ist. -/
theorem verbuecherungsfaehig_gdw (e : Entwurf) :
    pruefe e = .verbuecherungsfaehig ↔
      e.kaufvertrag.titelGueltig = true ∧ Eintragung.einverleibbar e.urkunde = true := by
  rw [← pruefeTitel_gdw]
  unfold pruefe Eintragung.einverleibbar
  cases h : pruefeTitel e <;> cases hm : (Eintragung.maengel e.urkunde).isEmpty <;> simp [hm]

/-- Befund (GBG § 32 Abs 1 lit b, RS0010950, RS0060642): Ohne Aufsandungserklärung ist der Entwurf
    nie verbücherungsfähig, selbst bei sonst vollständigem Vertrag. -/
theorem ohne_aufsandung_nie_verbuecherungsfaehig (e : Entwurf) (h : e.aufsandungserklaerung = false) :
    pruefe e ≠ .verbuecherungsfaehig := by
  intro hp
  have := ((verbuecherungsfaehig_gdw e).1 hp).2
  have h2 := (Eintragung.ohne_aufsandung_nicht_einverleibbar e.urkunde (by simpa [Entwurf.urkunde] using h)).1
  simp_all

/-- Das geprüfte Musterdokument. -/
def musterKaufvertrag : Entwurf where
  verkaeuferin := ⟨true, true⟩
  kaeufer := ⟨true, true⟩
  liegenschaftBezeichnet := true
  kaufpreis := ⟨30000000, true, true, true⟩
  allgemeineGueltigkeit := true
  formGueltig := true
  ortUndDatum := true
  aufsandungserklaerung := true
  art := .privat
  beglaubigung := .notariell
  vermerkMitGeburtsdatum := true
  ordentlich := true

/-- **Frage:** Besteht der Muster-Kaufvertrag über die Eigentumswohnung beide Prüfstufen?
    **Antwort:** Ja. Der Kaufvertrag ist ein gültiger Titel (Kaufpreis in Geld, bestimmt,
    gesetzmäßig) und die Urkunde hat Parteien mit Geburtsdatum, genaue Liegenschaftsbezeichnung,
    Aufsandungserklärung und notariell beglaubigte Unterschriften samt Geburtsdatum: Sie ist
    verbücherungsfähig (`.verbuecherungsfaehig`). -/
theorem muster_kaufvertrag_zulaessig : pruefe musterKaufvertrag = .verbuecherungsfaehig := by
  decide

/-! ## Gegenbeispiele: verbreitete Mängel und ihre Rechtsfolgen -/

/-- **Frage:** Gegenbeispiel 1 (fehlende Aufsandungserklärung): Der Vertrag nennt Parteien,
    Wohnung, Preis und ist beglaubigt, die Verkäuferin erklärt aber nirgends, dass sie in die
    Einverleibung einwilligt. Was folgt?
    **Antwort:** Der Kaufvertrag ist gültig, aber nicht einverleibungsfähig
    (`.titelGueltigNichtVerbuecherbar [.aufsandungserklaerungFehlt]`, GBG § 32 Abs 1 lit b): Der
    Käufer hat den Anspruch auf Eigentumsverschaffung, aber das Eigentum geht erst mit
    der Einverleibung über (ABGB § 431). -/
theorem gegenbeispiel_ohne_aufsandung :
    pruefe { musterKaufvertrag with aufsandungserklaerung := false }
      = .titelGueltigNichtVerbuecherbar [.aufsandungserklaerungFehlt] := by
  decide

/-- **Frage:** Gegenbeispiel 2 (Unterschriften nicht beglaubigt): Die Parteien unterschreiben den
    Kaufvertrag privat, ohne Notar oder Gericht.
    **Antwort:** Der Vertrag bleibt gültig, die Einverleibung scheitert (GBG § 31 Abs 1,
    `.unterschriftenNichtBeglaubigt`). Als Notariatsakt (öffentliche Urkunde) ginge es ohne
    Beglaubigung (GBG § 33 Abs 1 lit a). -/
theorem unbeglaubigt_gueltig_aber_nicht_einverleibbar :
    pruefe { musterKaufvertrag with beglaubigung := .keine, vermerkMitGeburtsdatum := false }
      = .titelGueltigNichtVerbuecherbar [.unterschriftenNichtBeglaubigt] ∧
    pruefe { musterKaufvertrag with art := .oeffentlich, beglaubigung := .keine,
                                    vermerkMitGeburtsdatum := false }
      = .verbuecherungsfaehig := by
  decide

/-- **Frage:** Gegenbeispiel 3 (Beglaubigungsvermerk ohne Geburtsdatum): Der Notar beglaubigt
    die Unterschriften, der Vermerk nennt aber kein Geburtsdatum der natürlichen Personen.
    **Antwort:** Nicht einverleibungsfähig (GBG § 31 Abs 1 letzter Halbsatz,
    `.beglaubigungsvermerkOhneGeburtsdatum`). -/
theorem gegenbeispiel_vermerk_ohne_geburtsdatum :
    pruefe { musterKaufvertrag with vermerkMitGeburtsdatum := false }
      = .titelGueltigNichtVerbuecherbar [.beglaubigungsvermerkOhneGeburtsdatum] := by
  decide

/-- **Frage:** Gegenbeispiel 4 (Käufer ohne Geburtsdatum): Der Vertrag nennt den Käufer nur mit
    Namen und Adresse. Was folgt?
    **Antwort:** Die Personen sind nach GBG § 27 Abs 2 nicht ausreichend bezeichnet
    (`.personenNichtBezeichnet`): nicht einverleibungsfähig, der Vertrag bleibt gültig. -/
theorem gegenbeispiel_kaeufer_ohne_geburtsdatum :
    pruefe { musterKaufvertrag with kaeufer := ⟨true, false⟩ }
      = .titelGueltigNichtVerbuecherbar [.personenNichtBezeichnet] := by
  decide

/-- **Frage:** Gegenbeispiel 5 (Kaufpreis): (a) Im Vertrag steht, der Kaufpreis werde „nach
    Vereinbarung“ festgelegt (unbestimmt). (b) Der Käufer soll statt Geld einen Pkw übergeben.
    **Antwort:** (a) Der Kaufvertrag ist ungültig (`.kaufvertragUngueltig .kaufpreisUnbestimmt`,
    ABGB § 1054 Satz 2). (b) Kein Kauf; bei teils Geld, teils Sache entscheidet der Wert (§ 1055):
    `Kauf.gemischt`. Das Modell nennt es `.kaufpreisNichtInGeld`. In beiden Fällen gibt es keine
    Verbücherung auf Grund dieses Titels. -/
theorem gegenbeispiel_kaufpreis :
    pruefe { musterKaufvertrag with kaufpreis := ⟨30000000, true, false, true⟩ }
      = .kaufvertragUngueltig .kaufpreisUnbestimmt ∧
    pruefe { musterKaufvertrag with kaufpreis := ⟨30000000, false, true, true⟩ }
      = .kaufvertragUngueltig .kaufpreisNichtInGeld ∧
    pruefe { musterKaufvertrag with kaufpreis := ⟨30000000, true, true, false⟩ }
      = .kaufvertragUngueltig .kaufpreisGesetzwidrig ∧
    pruefe { musterKaufvertrag with allgemeineGueltigkeit := false }
      = .kaufvertragUngueltig .sonstigerMangel := by
  decide

/-- **Frage:** Gegenbeispiel 6 (mehrere Mängel): Der Entwurf hat keine Aufsandungserklärung, keine
    Beglaubigung und keinen Ort und Tag.
    **Antwort:** Die Mängel werden einzeln genannt: `[.ortUndDatumFehlt,
    .unterschriftenNichtBeglaubigt, .aufsandungserklaerungFehlt]`; der Vertrag bleibt als
    Titel gültig. -/
theorem gegenbeispiel_mehrere_maengel :
    pruefe { musterKaufvertrag with ortUndDatum := false, beglaubigung := .keine,
                                    aufsandungserklaerung := false }
      = .titelGueltigNichtVerbuecherbar
          [.ortUndDatumFehlt, .unterschriftenNichtBeglaubigt, .aufsandungserklaerungFehlt] := by
  decide

end AustrianLawLean.Pruefungen.Wohnungskaufvertrag
