import AustrianLawLean.ABGB.Kauf
import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.GBG.Urkundennachweis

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

Zwei Zeugen nach § 34 GBG (`.zeugen34`) zählen nur bis 600 Euro Kaufpreis (`zeugen_nur_bis_600_euro`). Die Mängel werden nach
dem heutigen Recht geprüft (`pruefDatum`).

**Neun der zehn Grundbuch-Mängel kann der Prüfer melden, `.rechtsgrund` (§ 26 Abs 2 GBG) nicht:** Der
Rechtsgrund der Urkunde ist hier der Kaufvertrag selbst; ist er ungültig, bricht der Prüfer schon in
Stufe 1 ab (`.kaufvertragUngueltig`) und kommt nie zu Stufe 2. Der Satz
`rechtsgrund_im_pruefer_nie_gemeldet` hält das fest; die Beschreibung von `.rechtsgrund` in
`gbgMangelBeschreibung` bleibt für vollständige `match`-Ausdrücke stehen, kommt aber in keinem Bericht vor.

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

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`Entwurf.urkunde`, `Entwurf.zeugenGenuegenFestgestellt`): 16 Mutanten, 15 gültig, alle getötet,
1 ungültig.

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

-- Modultabelle: Prüfung 5: Kaufvertrag über eine Eigentumswohnung (ABGB §§ 1053 ff, GBG §§ 26 ff) | `muster_kaufvertrag_zulaessig`, `verbuecherungsfaehig_gdw`, `ohne_aufsandung_nie_verbuecherungsfaehig`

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

/-- Annahme: Der Entwurf ist noch nicht unterfertigt und wird nach dem heutigen Recht geprüft (Tag der Ausfertigung des
    Musterdokuments, nach allen Übergangsregeln des § 137 GBG). -/
def pruefDatum : Grundlagen.Datum := ⟨2026, 12, 4⟩

/-- § 34 GBG für den Entwurf: Ersetzen zwei Zeugen die Beglaubigung? Die angegebene Summe ist der Kaufpreis; die übrigen
    Voraussetzungen (zwei Zeugen mit Angaben, Einverleibung im Sprengel, keine landtäfliche Urkunde, keine Vollmacht)
    setzt `.zeugen34` voraus. -/
def Entwurf.zeugenGenuegenFestgestellt (e : Entwurf) : Bool :=
  GBG.Urkundennachweis.zeugenErsetzenBeglaubigung ⟨true, true, false, false, some e.kaufpreis.cent⟩ pruefDatum = .ja

/-- Die Urkunde im Sinne von `Eintragung.Urkunde`: Die Personen sind bezeichnet, wenn beide
    Parteien mit Namen und Geburtsdatum genannt sind (natürliche Personen, keine Registernummern); der Rechtsgrund ist gültig,
    wenn der Kaufvertrag als Titel gültig ist; zwei Zeugen zählen nur, wenn sie nach § 34 genügen. -/
def Entwurf.urkunde (e : Entwurf) : Eintragung.Urkunde where
  art := e.art
  formGueltig := e.formGueltig
  rechtsgrundGueltig := e.kaufvertrag.titelGueltig
  ohneSichtbareMaengel := e.ordentlich
  lesbar := e.ordentlich
  personenBezeichnet := e.verkaeuferin.bezeichnet && e.verkaeuferin.geburtsdatum &&
    e.kaeufer.bezeichnet && e.kaeufer.geburtsdatum
  registernummernAngegeben := true
  ortUndDatum := e.ortUndDatum
  beglaubigung := if e.beglaubigung == .zeugen34 && !e.zeugenGenuegenFestgestellt then .keine else e.beglaubigung
  vermerkMitGeburtsdatum := e.vermerkMitGeburtsdatum
  behoerdlicheGenehmigung := false
  liegenschaftBezeichnet := e.liegenschaftBezeichnet
  aufsandungserklaerung := e.aufsandungserklaerung

/-- Gründe, aus denen der Kaufvertrag selbst ungültig ist (§ 1054). -/
inductive Ungueltig where
  /-- Der Kaufpreis besteht nicht (nur) in Geld (§ 1054 Satz 2). Ob stattdessen ein Tausch oder ein
      gemischter Vertrag nach § 1055 vorliegt, prüft das Modell nicht. -/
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
    let m := Eintragung.maengel e.urkunde pruefDatum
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
      e.kaufvertrag.titelGueltig = true ∧ Eintragung.einverleibbar e.urkunde pruefDatum = true := by
  rw [← pruefeTitel_gdw]
  unfold pruefe Eintragung.einverleibbar
  cases h : pruefeTitel e <;> cases hm : (Eintragung.maengel e.urkunde pruefDatum).isEmpty <;> simp [hm]

/-- Befund (GBG § 32 Abs 1 lit b, RS0010950, RS0060642): Ohne Aufsandungserklärung ist der Entwurf
    nie verbücherungsfähig, selbst bei sonst vollständigem Vertrag. -/
theorem ohne_aufsandung_nie_verbuecherungsfaehig (e : Entwurf) (h : e.aufsandungserklaerung = false) :
    pruefe e ≠ .verbuecherungsfaehig := by
  intro hp
  have := ((verbuecherungsfaehig_gdw e).1 hp).2
  have h2 := (Eintragung.ohne_aufsandung_nicht_einverleibbar e.urkunde pruefDatum (by simpa [Entwurf.urkunde] using h)).1
  simp_all

/-- Befund (GBG § 26 Abs 2): Der Prüfer meldet `.rechtsgrund` nie. Der Rechtsgrund der Urkunde ist der
    Kaufvertrag; ist er ungültig, endet die Prüfung schon in Stufe 1. -/
theorem rechtsgrund_im_pruefer_nie_gemeldet (e : Entwurf) (ms : List Eintragung.Mangel)
    (h : pruefe e = .titelGueltigNichtVerbuecherbar ms) : Eintragung.Mangel.rechtsgrund ∉ ms := by
  have ht : e.kaufvertrag.titelGueltig = true := by
    unfold pruefe at h
    cases hp : pruefeTitel e with
    | some g => simp [hp] at h
    | none => exact (pruefeTitel_gdw e).1 hp
  unfold pruefe at h
  cases hp : pruefeTitel e with
  | some g => simp [hp] at h
  | none =>
    simp only [hp] at h
    split at h
    · simp at h
    · injection h with h
      subst h
      simp [Eintragung.maengel, Entwurf.urkunde, ht]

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
    ABGB § 1054 Satz 2). (b) Als Kauf ist der Vertrag nicht gültig; bei teils Geld, teils Sache
    entscheidet der Wert (§ 1055, `Kauf.gemischt`). Das Modell nennt es `.kaufpreisNichtInGeld` und
    prüft nicht, ob Tausch oder gemischter Vertrag vorliegt. Als Kauf gibt es in beiden Fällen keine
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

/-- **Frage:** Gegenbeispiel 7 (zwei Zeugen statt Beglaubigung): Genügen zwei Zeugen nach § 34 GBG?
    **Antwort:** Nur bei einem Kaufpreis bis 600 Euro. Darüber fehlt die Beglaubigung, beim Muster mit 300 000 Euro also
    (`.unterschriftenNichtBeglaubigt`). -/
theorem zeugen_nur_bis_600_euro :
    pruefe { musterKaufvertrag with beglaubigung := .zeugen34, kaufpreis := ⟨60000, true, true, true⟩ }
      = .verbuecherungsfaehig ∧
    pruefe { musterKaufvertrag with beglaubigung := .zeugen34, kaufpreis := ⟨60001, true, true, true⟩ }
      = .titelGueltigNichtVerbuecherbar [.unterschriftenNichtBeglaubigt] ∧
    pruefe { musterKaufvertrag with beglaubigung := .zeugen34 }
      = .titelGueltigNichtVerbuecherbar [.unterschriftenNichtBeglaubigt] := by
  decide

/-! ## Prüfbericht als Text (Seite „Ausprobieren“) -/

/-- Text und Norm zu jedem Grund der Ungültigkeit (Stufe 1, ABGB §§ 1053–1055). -/
def ungueltigBeschreibung : Ungueltig → String × String
  | .kaufpreisNichtInGeld =>
      ("§ 1054 Satz 2, § 1055 ABGB (NOR12018783, NOR12018784)",
       "Der Kaufpreis besteht nicht (nur) in barem Geld (§ 1054 Satz 2 ABGB); ob Tausch oder gemischter Vertrag (§ 1055) vorliegt, prüft das Modell nicht.")
  | .kaufpreisUnbestimmt =>
      ("§ 1054 Satz 2 ABGB (NOR12018783)",
       "Der Kaufpreis ist nicht bestimmt.")
  | .kaufpreisGesetzwidrig =>
      ("§ 1054 Satz 2 ABGB (NOR12018783)",
       "Der Kaufpreis ist gesetzwidrig.")
  | .sonstigerMangel =>
      ("§ 1054 Satz 1 ABGB (NOR12018783)",
       "Allgemeiner Gültigkeitsmangel nach den Regeln über Verträge.")

/-- Text und Norm zu jedem Grundbuch-Mangel (Stufe 2, GBG §§ 26–33). -/
def gbgMangelBeschreibung : Eintragung.Mangel → String × String
  | .form =>
      ("§ 26 Abs 1 GBG (NOR12025542)", "Urkunde liegt nicht in der vorgeschriebenen Form vor.")
  | .rechtsgrund =>
      -- Im Prüfer nicht erreichbar (`rechtsgrund_im_pruefer_nie_gemeldet`), nur für den vollständigen `match`.
      ("§ 26 Abs 2 GBG (NOR12025542)", "Gültiger Rechtsgrund (Titel) fehlt.")
  | .sichtbareMaengel =>
      ("§ 27 Abs 1 GBG (NOR40138273)", "Urkunde weist sichtbare Mängel auf, die ihre Glaubwürdigkeit schwächen.")
  | .nichtLesbar =>
      ("§ 27 Abs 1 GBG (NOR40138273)", "Urkunde ist nicht einwandfrei lesbar.")
  | .personenNichtBezeichnet =>
      ("§ 27 Abs 2 GBG (NOR40138273)", "Vertragsparteien sind nicht ausreichend (inkl. Geburtsdatum) bezeichnet.")
  | .ortUndDatumFehlt =>
      ("§ 27 Abs 3 GBG (NOR40138273)", "Angabe von Ort, Tag, Monat und Jahr der Ausfertigung fehlt.")
  | .unterschriftenNichtBeglaubigt =>
      ("§ 31 Abs 1 GBG (NOR40204928)", "Unterschriften auf der Privaturkunde sind nicht gerichtlich oder notariell beglaubigt.")
  | .beglaubigungsvermerkOhneGeburtsdatum =>
      ("§ 31 Abs 1 GBG (NOR40204928)", "Beglaubigungsvermerk nennt das Geburtsdatum natürlicher Personen nicht.")
  | .liegenschaftNichtBezeichnet =>
      ("§ 32 Abs 1 lit a GBG (NOR12025548)", "Liegenschaft (Einlagezahl, Katastralgemeinde, Grundstück) ist nicht genau bezeichnet.")
  | .aufsandungserklaerungFehlt =>
      ("§ 32 Abs 1 lit b GBG (NOR12025548; einschlägig: OGH RS0010950, RS0060642)",
       "Ausdrückliche Aufsandungserklärung (Einwilligung in die Einverleibung) fehlt.")

/-- Formatiert Cent als Euro-Betrag auf den Cent genau (z. B. `30000000` → `"300000,00 Euro"`). -/
def centText (c : Nat) : String :=
  let rest := c % 100
  s!"{c / 100},{if rest < 10 then "0" else ""}{rest} Euro"

/-- „1 Mangel“, sonst „n Mängel“. -/
def maengelText (n : Nat) : String := if n == 1 then "1 Mangel" else s!"{n} Mängel"

/-- Erzeugt die Feldübersicht eines `Entwurf`-Werts direkt aus seinen Feldern (jedes Feld kommt vor). -/
def formularText (titel : String) (e : Entwurf) : String :=
  let ja := fun (b : Bool) => if b then "ja" else "NEIN"
  let begStr := match e.beglaubigung with
    | .keine => "keine"
    | .notariell => "notariell beglaubigt"
    | .gerichtlich => "gerichtlich beglaubigt"
    | .zeugen34 => "zwei Zeugen nach § 34"
  let vermerkStr := match e.beglaubigung with
    | .keine | .zeugen34 => "–"
    | _ => ja e.vermerkMitGeburtsdatum
  let artStr := match e.art with
    | .privat => "Privaturkunde"
    | .oeffentlich => "öffentliche Urkunde (Notariatsakt)"
  String.intercalate "\n" [
    s!"WOHNUNGSKAUFVERTRAG: {titel}",
    "",
    s!"Urkundenart: {artStr}; Form gültig: {ja e.formGueltig}; ordentlich/lesbar: {ja e.ordentlich}.",
    s!"Verkäuferin: bezeichnet={ja e.verkaeuferin.bezeichnet}, Geburtsdatum={ja e.verkaeuferin.geburtsdatum}; " ++
      s!"Käufer: bezeichnet={ja e.kaeufer.bezeichnet}, Geburtsdatum={ja e.kaeufer.geburtsdatum}.",
    s!"Kaufgegenstand genau bezeichnet: {ja e.liegenschaftBezeichnet}; Kaufpreis: {centText e.kaufpreis.cent} " ++
      s!"(in Geld={ja e.kaufpreis.inGeld}, bestimmt={ja e.kaufpreis.bestimmt}, " ++
      s!"gesetzmäßig={ja e.kaufpreis.gesetzmaessig}).",
    s!"Allgemeine Gültigkeit des Vertrags (Geschäftsfähigkeit, Einigung, Verkehrsfähigkeit): {ja e.allgemeineGueltigkeit}.",
    "Ort und Datum: " ++ (if e.ortUndDatum then "vorhanden" else "FEHLT") ++
      "; Aufsandungserklärung: " ++ (if e.aufsandungserklaerung then "vorhanden" else "FEHLT") ++ ".",
    s!"Beglaubigung: {begStr}; Geburtsdatum im Beglaubigungsvermerk: {vermerkStr}."
  ]

/-- Stufe-1-Urteil in der Berichtskopfzeile; ein Kaufpreis ohne Geld macht den Vertrag nur als Kauf ungültig. -/
def stufe1Urteil : Ungueltig → String
  | .kaufpreisNichtInGeld => "ALS KAUF NICHT GÜLTIG."
  | _ => "UNGÜLTIG."

/-- Ergebniszeile bei ungültigem Titel. -/
def ergebnisUngueltig : Ungueltig → String
  | .kaufpreisNichtInGeld =>
      "Ergebnis: ALS KAUF IM MODELL NICHT VERBÜCHERBAR; Tausch und gemischte Verträge nicht geprüft."
  | _ => "Ergebnis: KAUFVERTRAG UNGÜLTIG im Modell (keine Verbücherung auf Grund dieses Titels)."

/-- Vollständiger Prüfbericht als Text (Stufe 1 ABGB, Stufe 2 GBG). -/
def bericht (titel : String) (e : Entwurf) : String :=
  match pruefe e with
  | .verbuecherungsfaehig =>
      String.intercalate "\n" [
        s!"PRÜFBERICHT: {titel}",
        "Stufe 1 (Titel, ABGB §§ 1053–1055): GÜLTIG.",
        "Stufe 2 (Verbücherung, GBG §§ 26–33): 0 Mängel.",
        "Ergebnis: VERBÜCHERUNGSFÄHIG im Modell.",
        "",
        "Keine Rechtsauskunft. Gilt nur im Modell."
      ]
  | .kaufvertragUngueltig g =>
      let (norm, text) := ungueltigBeschreibung g
      String.intercalate "\n" [
        s!"PRÜFBERICHT: {titel}",
        s!"Stufe 1 (Titel, ABGB §§ 1053–1055): {stufe1Urteil g}",
        ergebnisUngueltig g,
        "",
        s!"[1] Stufe 1 (Titel) — {norm}",
        s!"    {text}",
        "",
        "Keine Rechtsauskunft. Gilt nur im Modell."
      ]
  | .titelGueltigNichtVerbuecherbar ms =>
      let bloecke := ms.zipIdx.map fun (m, i) =>
        let (norm, text) := gbgMangelBeschreibung m
        s!"[{i + 1}] Stufe 2 (Verbücherung) — {norm}\n    {text}"
      String.intercalate "\n" ([
        s!"PRÜFBERICHT: {titel}",
        "Stufe 1 (Titel, ABGB §§ 1053–1055): GÜLTIG (Anspruch auf Eigentumsverschaffung besteht).",
        s!"Stufe 2 (Verbücherung, GBG §§ 26–33): {maengelText ms.length}.",
        "Ergebnis: TITEL GÜLTIG, ABER NICHT VERBÜCHERBAR im Modell.",
        ""
      ] ++ bloecke ++ ["", "Keine Rechtsauskunft. Gilt nur im Modell."])

/-- Beispielentwurf mit drei häufigen Grundbuch-Mängeln: ohne Ort/Datum, ohne Beglaubigung, ohne Aufsandung. -/
def beispielEntwurf : Entwurf :=
  { musterKaufvertrag with
    ortUndDatum := false,
    beglaubigung := .keine,
    aufsandungserklaerung := false }

/-- Entwurf mit den übrigen sechs Grundbuch-Mängeln (Form, sichtbare Mängel/Lesbarkeit, Personenbezeichnung,
    Liegenschaftsbezeichnung, Geburtsdatum im Beglaubigungsvermerk). -/
def entwurfWeitereMaengel : Entwurf :=
  { musterKaufvertrag with
    formGueltig := false,
    ordentlich := false,
    kaeufer := ⟨true, false⟩,
    liegenschaftBezeichnet := false,
    vermerkMitGeburtsdatum := false }

/-- Entwurf mit unbestimmtem Kaufpreis (Stufe 1 ungültig). -/
def entwurfPreisUnbestimmt : Entwurf :=
  { musterKaufvertrag with kaufpreis := ⟨30000000, true, false, true⟩ }

/-- Entwurf mit Kaufpreis nicht in Geld (etwa ein Pkw statt Geld; als Kauf ungültig). -/
def entwurfNichtInGeld : Entwurf :=
  { musterKaufvertrag with kaufpreis := ⟨30000000, false, true, true⟩ }

/-- Entwurf mit gesetzwidrigem Kaufpreis (Stufe 1 ungültig). -/
def entwurfPreisGesetzwidrig : Entwurf :=
  { musterKaufvertrag with kaufpreis := ⟨30000000, true, true, false⟩ }

/-- Entwurf mit sonstigem Mangel nach den Regeln über Verträge (Stufe 1 ungültig). -/
def entwurfSonstigerMangel : Entwurf :=
  { musterKaufvertrag with allgemeineGueltigkeit := false }

theorem entwuerfe_stufe1_alle_gruende :
    pruefe entwurfPreisUnbestimmt = .kaufvertragUngueltig .kaufpreisUnbestimmt ∧
    pruefe entwurfNichtInGeld = .kaufvertragUngueltig .kaufpreisNichtInGeld ∧
    pruefe entwurfPreisGesetzwidrig = .kaufvertragUngueltig .kaufpreisGesetzwidrig ∧
    pruefe entwurfSonstigerMangel = .kaufvertragUngueltig .sonstigerMangel := by
  decide

theorem entwurf_weitere_sechs_gbg_maengel :
    pruefe entwurfWeitereMaengel = .titelGueltigNichtVerbuecherbar
      [.form, .sichtbareMaengel, .nichtLesbar, .personenNichtBezeichnet,
       .beglaubigungsvermerkOhneGeburtsdatum, .liegenschaftNichtBezeichnet] := by
  decide

/-- Befund: `beispielEntwurf` und `entwurfWeitereMaengel` zeigen zusammen neun der zehn Grundbuch-Mängel;
    nur `.rechtsgrund` fehlt, und der ist im Prüfer nicht erreichbar
    (`rechtsgrund_im_pruefer_nie_gemeldet`). -/
theorem entwuerfe_neun_gbg_maengelarten (m : Eintragung.Mangel) (h : m ≠ .rechtsgrund) :
    m ∈ Eintragung.maengel beispielEntwurf.urkunde pruefDatum ++ Eintragung.maengel entwurfWeitereMaengel.urkunde pruefDatum := by
  cases m <;> first | exact absurd rfl h | decide

#eval IO.println (formularText "Eigentumswohnung Top 12, EZ 1234 KG Landstraße (Entwurf mit Mängeln)" beispielEntwurf)
#eval IO.println (bericht "Entwurf ohne Ort/Datum, ohne Beglaubigung und ohne Aufsandung" beispielEntwurf)
#eval IO.println (bericht "Muster-Kaufvertrag (verbücherungsfähig)" musterKaufvertrag)
#eval IO.println (bericht "Weitere Grundbuch-Mängel (Form, Lesbarkeit, Personen, Liegenschaft, Vermerk)" entwurfWeitereMaengel)
#eval IO.println (bericht "Kaufpreis unbestimmt (Titel ungültig)" entwurfPreisUnbestimmt)
#eval IO.println (bericht "Kaufpreis nicht in Geld (als Kauf nicht gültig)" entwurfNichtInGeld)
#eval IO.println (bericht "Kaufpreis gesetzwidrig (Titel ungültig)" entwurfPreisGesetzwidrig)
#eval IO.println (bericht "Sonstiger Vertragsmangel (Titel ungültig)" entwurfSonstigerMangel)

end AustrianLawLean.Pruefungen.Wohnungskaufvertrag
