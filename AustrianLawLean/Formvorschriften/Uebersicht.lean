import AustrianLawLean.ABGB.Vertragsform
import AustrianLawLean.ABGB.Schenkung
import AustrianLawLean.ABGB.Darlehen
import AustrianLawLean.ABGB.BuergschaftVertrag
import AustrianLawLean.ABGB.Nichtschuld
import AustrianLawLean.ABGB.TestamentForm
import AustrianLawLean.ABGB.Erbvertrag
import AustrianLawLean.ABGB.Erbverzicht
import AustrianLawLean.ABGB.Erwachsenenschutz
import AustrianLawLean.ABGB.VaterschaftAnerkenntnis
import AustrianLawLean.NotariatsaktsG.Pflicht
import AustrianLawLean.FAGG.Formgebote
import AustrianLawLean.VKrG.Vertragsform
import AustrianLawLean.Pruefungen.Mietvertrag
import AustrianLawLean.MRG.Kuendigung
import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.BTVG.Vertrag
import AustrianLawLean.KSchG.Immobiliengeschaefte
import AustrianLawLean.WEG.Begruendung
import AustrianLawLean.EheG.Eheschliessungsform
import AustrianLawLean.EPG.Begruendung
import AustrianLawLean.PatVG.Patientenverfuegung
import AustrianLawLean.AVRAG.Dienstzettel
import AustrianLawLean.MSchG.Aufloesung
import AustrianLawLean.BAG.Lehrvertrag
import AustrianLawLean.BAG.Aufloesung
import AustrianLawLean.VerG.Gruendung
import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.GmbHG.Geschaeftsanteile75
import AustrianLawLean.GmbHG.Vertragsaenderung49
import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.AVG.Anbringen
import AustrianLawLean.BAO.Anbringenweg
import AustrianLawLean.ZPO.SchriftsatzInhalt
import AustrianLawLean.Formvorschriften.Protokollanbringen
import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.KSchG.Ruecktritt

/-!
# Übersicht: Formvorschriften

Tabelle der Webseite ‚Formvorschriften‘: je Zeile die schwächste der betrachteten Formen, mit der die Funktion des
jeweiligen Moduls das gewünschte Ergebnis liefert (`noetig`), was ohne sie gilt (`folge`) und die Zellentexte der Seite
(`formZelle`, `folgeZelle`). Die Fassungen und Zitate stehen in den importierten Modulen.

## Lesart

Je Zeile werden nur die unter `stufen` genannten Formen verglichen, nicht alle denkbaren. Keine Rechtsauskunft.

**Was eingesetzt und nicht berechnet ist:** ‚Mündlich reicht‘ bei Kauf, unbefristetem Mietvertrag, Liegenschaftskauf und
Arbeitsvertrag beruht auf § 883 ABGB: Kein Gesetz, das hier gelesen wurde, verlangt eine Form; das Fehlen des Formgebots
ist als Eingabe `formwirkung false …` selbst eingesetzt. Die Folge ist dort, beim Rücktritt vom Online- und Telefongeschäft
und beim Antrag bei einer Behörde fest eingetragen. Beim Antrag liest `genuegt` die Form nicht. Die Zellentexte sind
Formulierungen der Webseite, nicht aus den Fachfunktionen abgeleitet. Die E-Mail bei der Mieterkündigung ist durch
OGH 8 Ob 74/24a entschieden (siehe `MRG.Kuendigung`).

## Befunde

* **Befund:** Schon das gesprochene Wort genügt nur bei den in `muendlich_genuegt_nur` genannten Zeilen.
* **Befund:** Die Spalte ‚Welche Form‘ der Seite ist `zellen_form`, die Spalte ‚Und ohne die Form?‘ ist `zellen_folge`.
-/

namespace AustrianLawLean.Formvorschriften.Uebersicht

open AustrianLawLean.ABGB AustrianLawLean.ABGB.Vertragsform AustrianLawLean.NotariatsaktsG AustrianLawLean.FAGG
open AustrianLawLean.VKrG AustrianLawLean.MRG AustrianLawLean.GBG AustrianLawLean.BTVG AustrianLawLean.KSchG
open AustrianLawLean.EheG AustrianLawLean.PatVG AustrianLawLean.AVRAG AustrianLawLean.BAG AustrianLawLean.GmbHG
open AustrianLawLean.UGB AustrianLawLean.AVG AustrianLawLean.BAO AustrianLawLean.ZPO AustrianLawLean.VStG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Formen, die die Zeilen vergleichen. -/
inductive Stufe where
  | muendlich
  | bestaetigung
  | text
  | unterschrift
  | eigenhaendig
  | dreiZeugen
  | beglaubigt
  | beurkundet
  | notariatsakt
  | beratung
  | behoerde
  | urkunde
  | gericht
  | eingabeweg
  | gerichtsweg
  deriving DecidableEq, Repr

/-- Der Text der Form auf der Webseite. -/
def Stufe.bezeichnung : Stufe → String
  | .muendlich => "Mündlich reicht"
  | .bestaetigung => "Zahlungspflicht ausdrücklich bestätigen"
  | .text => "Text, etwa E-Mail"
  | .unterschrift => "Unterschrift"
  | .eigenhaendig => "Ganz eigenhändig"
  | .dreiZeugen => "Unterschrift, eigener Zusatz, drei Zeugen"
  | .beglaubigt => "Beglaubigte Unterschrift"
  | .beurkundet => "Notar beurkundet"
  | .notariatsakt => "Notariatsakt"
  | .beratung => "Vor Notar, Anwalt oder Verein"
  | .behoerde => "Persönlich vor der Behörde"
  | .urkunde => "Öffentliche oder beglaubigte Urkunde"
  | .gericht => "Gerichtlich"
  | .eingabeweg => "Post, persönlich oder FinanzOnline"
  | .gerichtsweg => "Post, Einlaufstelle oder ERV"

/-- Was ohne die Form gilt. -/
inductive Folge where
  | keine
  | nichtGebunden
  | heiltDurchUebergabe
  | heiltDurchZahlung
  | giltTrotzdem
  | unbefristet
  | unwirksam
  | nichtEingetragen
  | nurErwerber
  | nichtBegruendet
  | ungueltig
  | nurBeachtlich
  | fristOffen
  | keineScheidung
  | schriftsatz
  | zaehltNicht
  | nichtVerlassen
  | offen
  deriving DecidableEq, Repr

/-- Der Text der Folge auf der Webseite. -/
def Folge.bezeichnung : Folge → String
  | .keine => "Keine Form vorgeschrieben"
  | .nichtGebunden => "Nicht gebunden"
  | .heiltDurchUebergabe => "Gilt, wenn die Sache übergeben wird"
  | .heiltDurchZahlung => "Unwirksam, gezahltes Geld bleibt weg"
  | .giltTrotzdem => "Gilt trotzdem"
  | .unbefristet => "Gilt unbefristet"
  | .unwirksam => "Unwirksam"
  | .nichtEingetragen => "Keine Eintragung"
  | .nurErwerber => "Nur der Erwerber kann es geltend machen"
  | .nichtBegruendet => "Kein Wohnungseigentum"
  | .ungueltig => "Ungültig"
  | .nurBeachtlich => "Nur beachtlich"
  | .fristOffen => "Verfahren beginnt nicht sicher"
  | .keineScheidung => "Keine einvernehmliche Scheidung"
  | .schriftsatz => "Berufung und Rekurs: nur schriftlich"
  | .zaehltNicht => "Zählt nicht"
  | .nichtVerlassen => "Ob es zählt, ist offen"
  | .offen => "Offen"

/-- Die Zeilen der Tabelle, in der Reihenfolge der Webseite. -/
inductive Zeile where
  /-- Kauf einer beweglichen Sache (§ 883 ABGB: keine gesetzliche Form). -/
  | kauf
  /-- Zahlungspflichtige Online-Bestellung (§ 8 Abs 2 FAGG). -/
  | onlineBestellung
  /-- Dienstleistung am Telefon, Anruf vom Unternehmen (§ 9 Abs 2 FAGG). -/
  | telefonDienstleistung
  /-- Rücktritt bei Online- und Telefongeschäften (§ 13 Abs 1 FAGG). -/
  | ruecktrittFernabsatz
  /-- Rücktritt vom Haustürgeschäft (§ 3 Abs 4 KSchG). -/
  | ruecktrittHaustuer
  /-- Schenkung ohne sofortige Übergabe (§ 943 ABGB, § 1 NotAktG). -/
  | schenkung
  /-- Zinsloses Darlehen ohne Übergabe (§ 984 Abs 2 ABGB). -/
  | darlehen
  /-- Bürgschaft (§ 1346 Abs 2 ABGB). -/
  | buergschaft
  /-- Verbraucherkreditvertrag (§ 20 Abs 1 VKrG): eine Pflicht, keine Gültigkeitsform. -/
  | kreditvertrag
  /-- Unbefristeter Mietvertrag (§ 883 ABGB). -/
  | mieteUnbefristet
  /-- Befristung eines Mietvertrags im Anwendungsbereich des MRG (§ 29 MRG). -/
  | mieteBefristet
  /-- Kündigung durch die Mieterin oder den Mieter (§ 33 MRG). -/
  | kuendigungMieter
  /-- Kündigung durch die Vermieterin oder den Vermieter (§ 33 MRG). -/
  | kuendigungVermieter
  /-- Kaufvertrag über Wohnung oder Grundstück (§ 883 ABGB). -/
  | kaufLiegenschaft
  /-- Eintragung ins Grundbuch auf einer Privaturkunde (§ 31 Abs 1 GBG). -/
  | grundbuch
  /-- Bauträgervertrag (§ 3 BTVG). -/
  | bautraeger
  /-- Alleinvermittlungsauftrag zwischen Makler und Verbraucher (§ 31 Abs 1 KSchG). -/
  | alleinvermittlung
  /-- Wohnungseigentumsvertrag (§ 3 Abs 1 Z 1 WEG). -/
  | wohnungseigentum
  /-- Eigenhändiges Testament (§ 578 ABGB). -/
  | testamentEigenhaendig
  /-- Nicht eigenhändig geschriebenes Testament (§ 579 ABGB). -/
  | testamentFremdhaendig
  /-- Erbvertrag zwischen Ehegatten (§ 1249 ABGB). -/
  | erbvertrag
  /-- Erb- oder Pflichtteilsverzicht (§ 551 Abs 1 ABGB). -/
  | erbverzicht
  /-- Ehepakt (§ 1 lit a NotAktG). -/
  | ehepakt
  /-- Eheschließung und eingetragene Partnerschaft (§§ 15, 17 EheG, § 6 EPG). -/
  | heirat
  /-- Einvernehmliche Scheidung (§ 55a Abs 2 EheG). -/
  | scheidung
  /-- Vorsorgevollmacht (§ 262 ABGB). -/
  | vorsorgevollmacht
  /-- Verbindliche Patientenverfügung (§§ 4 bis 7 PatVG). -/
  | patientenverfuegung
  /-- Anerkennung der Vaterschaft (§ 145 Abs 1 ABGB). -/
  | vaterschaft
  /-- Arbeitsvertrag (§ 883 ABGB). -/
  | arbeitsvertrag
  /-- Dienstzettel (§ 2 AVRAG): Pflicht des Arbeitgebers, keine Vertragsform. -/
  | dienstzettel
  /-- Einvernehmliche Auflösung in der Schutzzeit (§ 10 Abs 7 MSchG). -/
  | aufloesungSchwangere
  /-- Lehrvertrag (§ 12 Abs 1 und 7 BAG). -/
  | lehrvertrag
  /-- Auflösung eines Lehrverhältnisses (§ 15 Abs 2 BAG). -/
  | lehreLoesen
  /-- Anzeige eines neuen Vereins (§ 11 VerG). -/
  | vereinAnzeige
  /-- Gründung einer GmbH (§ 4 Abs 3 GmbHG). -/
  | gmbhGruenden
  /-- Übertragung eines GmbH-Anteils (§ 76 Abs 2 GmbHG). -/
  | gmbhAnteil
  /-- Änderung eines GmbH-Gesellschaftsvertrags (§ 49 Abs 1 GmbHG). -/
  | gmbhAenderung
  /-- Anmeldung zum Firmenbuch (§ 11 UGB). -/
  | firmenbuch
  /-- Antrag an eine Verwaltungsbehörde (§ 13 Abs 1 AVG). -/
  | antragBehoerde
  /-- Einspruch gegen eine Strafverfügung (§ 49 Abs 1 VStG). -/
  | einspruch
  /-- Beschwerde gegen einen Bescheid (§ 13 Abs 1 AVG). -/
  | rechtsmittel
  /-- Eingabe an das Finanzamt (§§ 85, 86a BAO). -/
  | finanzamt
  /-- Schriftsatz an ein Zivilgericht (§ 74 ZPO). -/
  | gericht
  /-- Klage ohne Anwalt beim Bezirks- oder Arbeitsgericht (§ 434 ZPO, § 39 ASGG). -/
  | klageProtokoll
  deriving DecidableEq, Repr

/-- Alle Zeilen. -/
def Zeile.alle : List Zeile :=
  [.kauf, .onlineBestellung, .telefonDienstleistung, .ruecktrittFernabsatz, .ruecktrittHaustuer, .schenkung, .darlehen, .buergschaft,
   .kreditvertrag, .mieteUnbefristet, .mieteBefristet, .kuendigungMieter, .kuendigungVermieter, .kaufLiegenschaft,
   .grundbuch, .bautraeger, .alleinvermittlung, .wohnungseigentum, .testamentEigenhaendig, .testamentFremdhaendig,
   .erbvertrag, .erbverzicht, .ehepakt, .heirat, .scheidung, .vorsorgevollmacht, .patientenverfuegung, .vaterschaft,
   .arbeitsvertrag, .dienstzettel, .aufloesungSchwangere, .lehrvertrag, .lehreLoesen, .vereinAnzeige, .gmbhGruenden,
   .gmbhAnteil, .gmbhAenderung, .firmenbuch, .antragBehoerde, .einspruch, .rechtsmittel, .finanzamt, .gericht, .klageProtokoll]

/-! ## Hilfswerte -/

/-- Die Urkunde der Schenkung, je nach Form. -/
def urkunde : Stufe → Schenkung.Urkunde
  | .notariatsakt => .notariatsakt
  | .muendlich => .muendlich
  | _ => .schriftlich

/-- Der Muster-Mietvertrag, auf fünf Jahre befristet, mit oder ohne Schriftform. -/
def befristet (schriftlich : Bool) : Mietvertrag.Wohnungsmietvertrag :=
  { Pruefungen.Mietvertrag.musterMietvertrag with dauer := some (.befristet 60 schriftlich 0 3) }

/-- Eine Privaturkunde ohne Genehmigung einer Behörde. -/
def privaturkunde : Eintragung.Urkunde :=
  { art := .privat, formGueltig := true, rechtsgrundGueltig := true, ohneSichtbareMaengel := true, lesbar := true,
    personenBezeichnet := true, registernummernAngegeben := true, ortUndDatum := true, beglaubigung := .keine,
    vermerkMitGeburtsdatum := false, behoerdlicheGenehmigung := false, liegenschaftBezeichnet := true,
    aufsandungserklaerung := true }

/-- Ein Wohnungseigentumsvertrag aller Miteigentümer über alle Objekte. -/
def wev (schriftlich : Bool) : WEG.Begruendung.Vorhaben :=
  { titel := .wohnungseigentumsvertrag, schriftlich := schriftlich, alleObjekte := true }

/-- Die Erklärung vor dem Standesamt. -/
def trauung (persoenlich : Bool) : Eheschliessungsform.Erklaerung :=
  { persoenlich := persoenlich, gleichzeitig := persoenlich, erklaert := true, bedingtOderBefristet := false,
    alsAbgegebenBeurkundet := persoenlich }

/-- Eine Verfügung, die alle Voraussetzungen erfüllt, außer (ohne Berufsperson) Errichtung und Belehrung dort. -/
def patient (vorBerufsperson : Bool) : Patientenverfuegung.Verfuegung :=
  { Patientenverfuegung.vollstaendig with
    vorBerufsperson := vorBerufsperson, belehrt := vorBerufsperson, belehrungDokumentiert := vorBerufsperson }

/-- Eine einvernehmliche Auflösung eines volljährigen Lehrlings mit Amtsbestätigung. -/
def lage (schriftlich : Bool) : BAG.Aufloesung.Lage :=
  { art := .einvernehmlich, vom := .lehrling, schriftlich := schriftlich, amtsbestaetigung := true }

/-- Eine vollständige Vereinsanzeige, schriftlich oder nicht. -/
def anzeige (schriftlich : Bool) : VerG.Gruendung.Errichtungsanzeige :=
  { einlangen := 0, schriftlich := schriftlich, name := true, geburtsdatum := true, geburtsort := true, anschrift := true,
    statuten := true }

/-! ## Die Spalten -/

/-- Die je Zeile verglichenen Formen, die schwächste zuerst. -/
def stufen : Zeile → List Stufe
  | .kauf => [.muendlich, .text]
  | .onlineBestellung => [.muendlich, .bestaetigung]
  | .telefonDienstleistung => [.muendlich, .text]
  | .ruecktrittFernabsatz => [.muendlich]
  | .ruecktrittHaustuer => [.muendlich]
  | .schenkung => [.muendlich, .unterschrift, .notariatsakt]
  | .darlehen => [.muendlich, .unterschrift]
  | .buergschaft => [.muendlich, .text, .unterschrift]
  | .kreditvertrag => [.muendlich, .text]
  | .mieteUnbefristet => [.muendlich]
  | .mieteBefristet => [.muendlich, .text, .unterschrift]
  | .kuendigungMieter => [.muendlich, .text, .unterschrift]
  | .kuendigungVermieter => [.muendlich, .unterschrift, .gericht]
  | .kaufLiegenschaft => [.muendlich]
  | .grundbuch => [.unterschrift, .beglaubigt]
  | .bautraeger => [.muendlich, .unterschrift]
  | .alleinvermittlung => [.muendlich, .text, .unterschrift]
  | .wohnungseigentum => [.muendlich, .unterschrift]
  | .testamentEigenhaendig => [.muendlich, .unterschrift, .eigenhaendig]
  | .testamentFremdhaendig => [.unterschrift, .dreiZeugen]
  | .erbvertrag => [.unterschrift, .notariatsakt]
  | .erbverzicht => [.unterschrift, .notariatsakt]
  | .ehepakt => [.unterschrift, .notariatsakt]
  | .heirat => [.unterschrift, .behoerde]
  | .scheidung => [.muendlich, .unterschrift]
  | .vorsorgevollmacht => [.unterschrift, .beglaubigt, .beratung]
  | .patientenverfuegung => [.unterschrift, .beratung]
  | .vaterschaft => [.unterschrift, .urkunde]
  | .arbeitsvertrag => [.muendlich]
  | .dienstzettel => [.muendlich, .text]
  | .aufloesungSchwangere => [.muendlich, .unterschrift]
  | .lehrvertrag => [.muendlich, .unterschrift]
  | .lehreLoesen => [.muendlich, .unterschrift]
  | .vereinAnzeige => [.muendlich, .text]
  | .gmbhGruenden => [.unterschrift, .notariatsakt]
  | .gmbhAnteil => [.unterschrift, .notariatsakt]
  | .gmbhAenderung => [.unterschrift, .beurkundet]
  | .firmenbuch => [.unterschrift, .beglaubigt]
  | .antragBehoerde => [.muendlich, .text]
  | .einspruch => [.muendlich, .text]
  | .rechtsmittel => [.muendlich, .text]
  | .finanzamt => [.text, .eingabeweg]
  | .gericht => [.text, .gerichtsweg]
  | .klageProtokoll => [.muendlich]

/-- Liefert die Fachfunktion mit dieser Form das gewünschte Ergebnis? -/
def genuegt : Zeile → Stufe → Bool
  | .kauf, s => formwirkung false (s != .muendlich) == .formfrei
  | .onlineBestellung, s => Formgebote.onlineGebunden (s == .bestaetigung) != some false
  | .telefonDienstleistung, s => Formgebote.telefonGebunden (s == .text) (s == .text)
  | .ruecktrittFernabsatz, _ => Formgebote.ruecktrittForm == .keine
  | .ruecktrittHaustuer, s => Ruecktritt.erklaerungsweiseZulaessig (if s == .muendlich then .muendlich else .schriftlich)
  | .schenkung, s => Schenkung.gueltigNachNotariatsaktsgesetz .nein (urkunde s) == .ja
  | .darlehen, s => Darlehen.form984 .unentgeltlich false (s == .unterschrift) != .formFehlt
  | .buergschaft, s => BuergschaftVertrag.Buergschaft.gueltig .nurSchriftlichkeit
      { BuergschaftVertrag.Buergschaft.muster with schriftlich := s == .unterschrift } == .ja
  | .kreditvertrag, s => VKrG.Vertragsform.erstellungsPflichtErfuellt (if s == .text then .dauerhafterDatentraeger else .nurMuendlich)
  | .mieteUnbefristet, s => formwirkung false (s != .muendlich) == .formfrei
  | .mieteBefristet, s => !Mietvertrag.giltAlsUnbefristet (befristet (s == .unterschrift))
  | .kuendigungMieter, s => Kuendigung.formWirksam .mieter (if s == .unterschrift then .schriftlich else .muendlich)
  | .kuendigungVermieter, s => Kuendigung.formWirksam .vermieter (match s with | .gericht => .gerichtlich | .unterschrift => .schriftlich | _ => .muendlich)
  | .kaufLiegenschaft, s => formwirkung false (s != .muendlich) == .formfrei
  | .grundbuch, s => s == .beglaubigt || !Eintragung.beglaubigungNoetig privaturkunde
  | .bautraeger, s => !Vertrag.formmangelGeltend (s == .unterschrift) .erwerber false false
  | .alleinvermittlung, s => Immobiliengeschaefte.wirksamAbs1 .alleinvermittlungsauftrag
      ⟨s != .muendlich, s == .unterschrift, .ja⟩ == .ja
  | .wohnungseigentum, s => !((WEG.Begruendung.maengel (wev (s == .unterschrift))).contains .vertragUnvollstaendig)
  | .testamentEigenhaendig, s => (TestamentForm.pruefeEigenhaendig
      { textEigenhaendig := s == .eigenhaendig, unterschriftEigenhaendig := s != .muendlich }).istGueltig
  | .testamentFremdhaendig, s => (TestamentForm.pruefeFremdhaendig { zeugen := if s == .dreiZeugen then TestamentForm.dreiZeugen else [] }).istGueltig
  | .erbvertrag, s => Erbvertrag.erbvertragGueltigkeit .ehegatten (s == .notariatsakt) true == .gueltig
  | .erbverzicht, s => Erbverzicht.verzichtFormgueltig (if s == .notariatsakt then .notariatsakt else .schriftlich)
  | .ehepakt, s => s == .notariatsakt || !Pflicht.noetig .ehepakt
  | .scheidung, s => Scheidung.vereinbarungFormgerecht (s == .unterschrift) false
  | .heirat, s => Eheschliessungsform.formEingehalten (trauung (s == .behoerde)) &&
      EPG.Begruendung.formGewahrt ⟨s == .behoerde, s == .behoerde, s == .behoerde, false⟩
  | .vorsorgevollmacht, s => Erwachsenenschutz.Form.erfuellt ⟨true, s != .muendlich, s == .beratung, s == .beratung, s == .beratung⟩
  | .patientenverfuegung, s => Patientenverfuegung.status (patient (s == .beratung)) 0 == .verbindlich
  | .vaterschaft, s => VaterschaftAnerkenntnis.formgerecht145 true (s == .urkunde)
  | .arbeitsvertrag, s => formwirkung false (s != .muendlich) == .formfrei
  | .dienstzettel, s => Dienstzettel.formErfuellt (if s == .text then .elektronisch else .muendlich) true
  | .aufloesungSchwangere, s => MSchG.Aufloesung.einvernehmlich (s == .unterschrift) false false != some false
  | .lehrvertrag, s => Lehrvertrag.schriftformEingehalten (if s == .unterschrift then .schriftlich else .muendlich)
  | .lehreLoesen, s => BAG.Aufloesung.pruefe (lage (s == .unterschrift)) == .wirksam
  | .vereinAnzeige, s => (anzeige (s == .text)).vollstaendig
  | .gmbhGruenden, s => Gesellschaftsvertrag4.formErfordernis4 .wortlaut .gesellschaftsvertrag
      (if s == .notariatsakt then .notariatsakt else .andereForm) != .ausgeschlossen
  | .gmbhAnteil, s => Geschaeftsanteile75.formerfordernis76 .wortlaut .uebertragungUnterLebenden
      (if s == .notariatsakt then .notariatsakt else .schriftlich) .nein != .ausgeschlossen
  | .gmbhAenderung, s => Vertragsaenderung49.formBeschluss49 (if s == .beurkundet then .notarielleBeurkundung else .andere) false false != .ausgeschlossen
  | .firmenbuch, s => s == .beglaubigt || FirmenbuchFuehrung.beglaubigungErforderlich ⟨false, false, false, .nein⟩ != .beglaubigt
  | .antragBehoerde, _ => Anbringen.erlaubt ⟨false, false, false, false⟩ == .schriftlichOderGesprochen
  | .einspruch, s => Strafverfahren.einspruchFormZulaessig (if s == .muendlich then .muendlich else .schriftlich)
  | .rechtsmittel, s => if s == .muendlich then Anbringen.erlaubt ⟨true, false, false, false⟩ != .nurSchriftlich
    else Anbringen.schriftlichZulaessig .email true false == some true
  | .finanzamt, s => Anbringenweg.istEingabe (if s == .eingabeweg then .finanzOnline else .email) .sonstiges
      Anbringenweg.neueFassungAb == .ja
  | .gericht, s => SchriftsatzInhalt.wegZulaessig (if s == .gerichtsweg then .post else .email) == .besteht
  | .klageProtokoll, _ => Protokollanbringen.klageZuProtokoll .bezirksgericht false &&
      Protokollanbringen.klageZuProtokoll .arbeitsSozialgericht false

/-- Die schwächste verglichene Form, die genügt. -/
def noetig (z : Zeile) : Option Stufe := (stufen z).find? (genuegt z)

/-- Was ohne die Form gilt; `offen`, wenn die Fachfunktion es nicht so ergibt. -/
def folge : Zeile → Folge
  | .kauf => .keine
  | .onlineBestellung => if Formgebote.onlineGebunden false = some false then .nichtGebunden else .offen
  | .telefonDienstleistung => if Formgebote.telefonGebunden false false = false then .nichtGebunden else .offen
  | .ruecktrittFernabsatz => .keine
  | .ruecktrittHaustuer => .keine
  | .schenkung => if Pflicht.noetig (.schenkung true) = false then .heiltDurchUebergabe else .offen
  | .darlehen => if Darlehen.form984 .unentgeltlich true false = .keineFormVerlangt then .heiltDurchUebergabe else .offen
  | .buergschaft => if Nichtschuld.Zahlung.rueckforderung .wortlaut { Nichtschuld.beispielIrrtum with nurFormungueltig := true } = .ausgeschlossen
    then .heiltDurchZahlung else .offen
  | .kreditvertrag => if VKrG.Vertragsform.formmangelFolge = .wirksamkeitUnberuehrt then .giltTrotzdem else .offen
  | .mieteUnbefristet => .keine
  | .mieteBefristet => if Mietvertrag.giltAlsUnbefristet (befristet false) = true then .unbefristet else .offen
  | .kuendigungMieter => if Kuendigung.formWirksam .mieter .muendlich = false then .unwirksam else .offen
  | .kuendigungVermieter => if Kuendigung.formWirksam .vermieter .schriftlich = false then .unwirksam else .offen
  | .kaufLiegenschaft => .keine
  | .grundbuch => if Eintragung.beglaubigungNoetig privaturkunde = true then .nichtEingetragen else .offen
  | .bautraeger => if Vertrag.formmangelGeltend false .bautraeger false false = false then .nurErwerber else .offen
  | .alleinvermittlung => if Immobiliengeschaefte.wirksamAbs1 .alleinvermittlungsauftrag ⟨true, false, .ja⟩ = .nein then .unwirksam else .offen
  | .wohnungseigentum => if (WEG.Begruendung.maengel (wev false)).contains .vertragUnvollstaendig then .nichtBegruendet else .offen
  | .testamentEigenhaendig => if (TestamentForm.pruefeEigenhaendig { textEigenhaendig := false, unterschriftEigenhaendig := true }).istGueltig = false
    then .ungueltig else .offen
  | .testamentFremdhaendig => if (TestamentForm.pruefeFremdhaendig { zeugen := [] }).istGueltig = false then .ungueltig else .offen
  | .erbvertrag => if Erbvertrag.erbvertragGueltigkeit .ehegatten false true = .ungueltig then .ungueltig else .offen
  | .erbverzicht => if Erbverzicht.verzichtFormgueltig .schriftlich = false then .ungueltig else .offen
  | .ehepakt => if Pflicht.noetig .ehepakt = true then .ungueltig else .offen
  | .scheidung => if Scheidung.vereinbarungFormgerecht false false = false then .keineScheidung else .offen
  | .heirat => if EPG.Begruendung.formGewahrt ⟨false, true, true, false⟩ = false then .ungueltig else .offen
  | .vorsorgevollmacht => if Erwachsenenschutz.Form.erfuellt ⟨true, true, false, false, false⟩ = false then .ungueltig else .offen
  | .patientenverfuegung => if Patientenverfuegung.status (patient false) 0 = .beachtlich then .nurBeachtlich else .offen
  | .vaterschaft => if VaterschaftAnerkenntnis.formgerecht145 true false = false then .ungueltig else .offen
  | .arbeitsvertrag => .keine
  | .dienstzettel => if Dienstzettel.formErfuellt .muendlich true = false then .giltTrotzdem else .offen
  | .aufloesungSchwangere => if MSchG.Aufloesung.einvernehmlich false false false = some false then .unwirksam else .offen
  | .lehrvertrag => if Lehrvertrag.formmangelFolge = .keineNichtigkeit then .giltTrotzdem else .offen
  | .lehreLoesen => if BAG.Aufloesung.pruefe (lage false) = .schriftformFehlt then .unwirksam else .offen
  | .vereinAnzeige => if (anzeige false).vollstaendig = false then .fristOffen else .offen
  | .gmbhGruenden => if Gesellschaftsvertrag4.formErfordernis4 .wortlaut .gesellschaftsvertrag .andereForm = .ausgeschlossen then .ungueltig else .offen
  | .gmbhAnteil => if Geschaeftsanteile75.formerfordernis76 .wortlaut .uebertragungUnterLebenden .schriftlich .nein = .ausgeschlossen
    then .ungueltig else .offen
  | .gmbhAenderung => if Vertragsaenderung49.formBeschluss49 .andere false false = .ausgeschlossen then .ungueltig else .offen
  | .firmenbuch => if FirmenbuchFuehrung.beglaubigungErforderlich ⟨false, false, false, .nein⟩ = .beglaubigt then .nichtEingetragen else .offen
  | .antragBehoerde => .keine
  | .einspruch => .keine
  | .rechtsmittel => if Anbringen.erlaubt ⟨true, false, false, false⟩ = .nurSchriftlich then .unwirksam else .offen
  | .finanzamt => if Anbringenweg.istEingabe .email .sonstiges Anbringenweg.neueFassungAb = .nein then .zaehltNicht else .offen
  | .gericht => if SchriftsatzInhalt.wegZulaessig .email = .offen then .nichtVerlassen else .offen
  | .klageProtokoll => if Protokollanbringen.klageZuProtokoll .bezirksgericht true = false then .schriftsatz else .offen

/-! ## Die Zellen der Webseite -/

/-- Die Zelle ‚Welche Form‘: die berechnete Form, wo nötig mit der Einschränkung, ohne die jemand ein Recht verliert. -/
def formZelle (z : Zeile) : String :=
  match noetig z with
  | none => "offen"
  | some s =>
    match z, s with
    | .onlineBestellung, .bestaetigung => "Zahlungspflicht ausdrücklich bestätigen (Knopf)"
    | .telefonDienstleistung, .text => "Firma bestätigt das Angebot, Sie nehmen an (beides als Text, etwa E-Mail)"
    | .ruecktrittFernabsatz, .muendlich => "Mündlich reicht, innerhalb der Rücktrittsfrist"
    | .ruecktrittHaustuer, .muendlich => "Mündlich reicht, innerhalb der Rücktrittsfrist"
    | .mieteBefristet, .unterschrift => "Unterschrift beider Seiten"
    | .kuendigungMieter, .unterschrift => "Unterschrift; gewöhnliche E-Mail genügt nicht"
    | .testamentEigenhaendig, .eigenhaendig => "Ganz eigenhändig; ab 18"
    | .testamentFremdhaendig, .dreiZeugen => "Unterschrift und eigener Zusatz; drei Zeugen mit Zeugenzusatz (ab 18)"
    | .patientenverfuegung, .beratung => "Vor Notar, Anwalt, Verein oder Patientenvertretung; gilt höchstens 8 Jahre"
    | .vaterschaft, .urkunde => "Persönlich, in inländischer öffentlicher oder beglaubigter Urkunde"
    | .dienstzettel, .text => "Papier; elektronisch nur, wenn Sie das wählen"
    | .aufloesungSchwangere, .unterschrift => "Unterschrift; unter 18 auch Bescheinigung über die Belehrung"
    | .lehreLoesen, .unterschrift => "Unterschrift; einvernehmlich nach der Probezeit auch Bestätigung (Gericht oder AK)"
    | .antragBehoerde, .muendlich => "Mündlich, wenn keine Frist daran hängt (nicht beim Finanzamt)"
    | .einspruch, .muendlich => "Mündlich oder schriftlich, binnen zwei Wochen ab Zustellung"
    | .rechtsmittel, .text => "Schriftlich; E-Mail nur, wenn die Behörde sie zulässt (beim Finanzamt nie)"
    | .finanzamt, .eingabeweg => "FinanzOnline, oder unterschrieben per Post oder persönlich (ab 2027)"
    | .klageProtokoll, .muendlich => "Ohne Anwalt auch mündlich zu Protokoll (Bezirks- oder Arbeitsgericht)"
    | _, s => s.bezeichnung

/-- Die Zelle ‚Und ohne die Form?‘. -/
def folgeZelle (z : Zeile) : String :=
  match z, folge z with
  | .bautraeger, .nurErwerber => "Nur der Erwerber kann es geltend machen, bis zum Ende der Sicherungspflicht"
  | _, f => f.bezeichnung

/-! ## Die Tabelle -/

/-- **Befund:** Die schwächste genügende Form je Zeile, aus den Fachfunktionen berechnet. -/
theorem formen_tabelle : Zeile.alle.map noetig =
    [some .muendlich, some .bestaetigung, some .text, some .muendlich, some .muendlich, some .notariatsakt,
     some .unterschrift, some .unterschrift, some .text, some .muendlich, some .unterschrift, some .unterschrift,
     some .gericht, some .muendlich, some .beglaubigt, some .unterschrift, some .unterschrift, some .unterschrift,
     some .eigenhaendig, some .dreiZeugen, some .notariatsakt, some .notariatsakt, some .notariatsakt,
     some .behoerde, some .unterschrift, some .beratung, some .beratung, some .urkunde, some .muendlich,
     some .text, some .unterschrift, some .unterschrift, some .unterschrift, some .text, some .notariatsakt,
     some .notariatsakt, some .beurkundet, some .beglaubigt, some .muendlich, some .muendlich, some .text,
     some .eingabeweg, some .gerichtsweg, some .muendlich] := by decide

/-- **Befund:** Die Folge ohne die Form je Zeile. -/
theorem folgen_tabelle : Zeile.alle.map folge =
    [.keine, .nichtGebunden, .nichtGebunden, .keine, .keine, .heiltDurchUebergabe, .heiltDurchUebergabe,
     .heiltDurchZahlung, .giltTrotzdem, .keine, .unbefristet, .unwirksam, .unwirksam, .keine, .nichtEingetragen,
     .nurErwerber, .unwirksam, .nichtBegruendet, .ungueltig, .ungueltig, .ungueltig, .ungueltig, .ungueltig,
     .ungueltig, .keineScheidung, .ungueltig, .nurBeachtlich, .ungueltig, .keine, .giltTrotzdem, .unwirksam,
     .giltTrotzdem, .unwirksam, .fristOffen, .ungueltig, .ungueltig, .ungueltig, .nichtEingetragen, .keine,
     .keine, .unwirksam, .zaehltNicht, .nichtVerlassen, .schriftsatz] := by decide

/-- **Befund:** Die Spalte ‚Welche Form‘ der Webseite. -/
theorem zellen_form : Zeile.alle.map formZelle =
    ["Mündlich reicht", "Zahlungspflicht ausdrücklich bestätigen (Knopf)",
     "Firma bestätigt das Angebot, Sie nehmen an (beides als Text, etwa E-Mail)",
     "Mündlich reicht, innerhalb der Rücktrittsfrist", "Mündlich reicht, innerhalb der Rücktrittsfrist",
     "Notariatsakt", "Unterschrift", "Unterschrift", "Text, etwa E-Mail", "Mündlich reicht",
     "Unterschrift beider Seiten", "Unterschrift; gewöhnliche E-Mail genügt nicht", "Gerichtlich",
     "Mündlich reicht", "Beglaubigte Unterschrift", "Unterschrift", "Unterschrift", "Unterschrift",
     "Ganz eigenhändig; ab 18", "Unterschrift und eigener Zusatz; drei Zeugen mit Zeugenzusatz (ab 18)",
     "Notariatsakt", "Notariatsakt", "Notariatsakt", "Persönlich vor der Behörde", "Unterschrift",
     "Vor Notar, Anwalt oder Verein",
     "Vor Notar, Anwalt, Verein oder Patientenvertretung; gilt höchstens 8 Jahre",
     "Persönlich, in inländischer öffentlicher oder beglaubigter Urkunde", "Mündlich reicht",
     "Papier; elektronisch nur, wenn Sie das wählen",
     "Unterschrift; unter 18 auch Bescheinigung über die Belehrung", "Unterschrift",
     "Unterschrift; einvernehmlich nach der Probezeit auch Bestätigung (Gericht oder AK)", "Text, etwa E-Mail",
     "Notariatsakt", "Notariatsakt", "Notar beurkundet", "Beglaubigte Unterschrift",
     "Mündlich, wenn keine Frist daran hängt (nicht beim Finanzamt)",
     "Mündlich oder schriftlich, binnen zwei Wochen ab Zustellung",
     "Schriftlich; E-Mail nur, wenn die Behörde sie zulässt (beim Finanzamt nie)",
     "FinanzOnline, oder unterschrieben per Post oder persönlich (ab 2027)", "Post, Einlaufstelle oder ERV",
     "Ohne Anwalt auch mündlich zu Protokoll (Bezirks- oder Arbeitsgericht)"] := by rfl

/-- **Befund:** Die Spalte ‚Und ohne die Form?‘ der Webseite. -/
theorem zellen_folge : Zeile.alle.map folgeZelle =
    ["Keine Form vorgeschrieben", "Nicht gebunden", "Nicht gebunden", "Keine Form vorgeschrieben",
     "Keine Form vorgeschrieben", "Gilt, wenn die Sache übergeben wird", "Gilt, wenn die Sache übergeben wird",
     "Unwirksam, gezahltes Geld bleibt weg", "Gilt trotzdem", "Keine Form vorgeschrieben", "Gilt unbefristet",
     "Unwirksam", "Unwirksam", "Keine Form vorgeschrieben", "Keine Eintragung",
     "Nur der Erwerber kann es geltend machen, bis zum Ende der Sicherungspflicht", "Unwirksam",
     "Kein Wohnungseigentum", "Ungültig", "Ungültig", "Ungültig", "Ungültig", "Ungültig", "Ungültig",
     "Keine einvernehmliche Scheidung", "Ungültig", "Nur beachtlich", "Ungültig", "Keine Form vorgeschrieben",
     "Gilt trotzdem", "Unwirksam", "Gilt trotzdem", "Unwirksam", "Verfahren beginnt nicht sicher", "Ungültig",
     "Ungültig", "Ungültig", "Keine Eintragung", "Keine Form vorgeschrieben", "Keine Form vorgeschrieben",
     "Unwirksam", "Zählt nicht", "Ob es zählt, ist offen", "Berufung und Rekurs: nur schriftlich"] := by rfl

/-- **Befund:** Die Tabelle erfasst jede Zeile. -/
theorem formzeilen_vollstaendig (z : Zeile) : z ∈ Zeile.alle := by cases z <;> decide

/-- **Befund:** Bei genau diesen Zeilen genügt schon das gesprochene Wort. -/
theorem muendlich_genuegt_nur :
    Zeile.alle.filter (fun z => genuegt z .muendlich) =
      [.kauf, .ruecktrittFernabsatz, .ruecktrittHaustuer, .mieteUnbefristet, .kaufLiegenschaft, .arbeitsvertrag,
       .antragBehoerde, .einspruch, .klageProtokoll] := by decide

end AustrianLawLean.Formvorschriften.Uebersicht
