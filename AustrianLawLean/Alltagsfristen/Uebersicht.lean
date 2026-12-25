import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Vorverfahren
import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.AVG.Erlassung
import AustrianLawLean.BAO.Beschwerde
import AustrianLawLean.EStG.Veranlagung
import AustrianLawLean.ZPO.Notfristen464
import AustrianLawLean.ZPO.Rekursverfahren521
import AustrianLawLean.ZPO.Klage226
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.Aufkuendigung560
import AustrianLawLean.FAGG.Ruecktrittsfrist
import AustrianLawLean.KSchG.RuecktrittFristende
import AustrianLawLean.VKrG.Verbraucherkredit
import AustrianLawLean.VGG.Frist
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.ABGB.VerjaehrungKlage
import AustrianLawLean.ABGB.VerjaehrungKurzeFristen
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.ArbVG.Kuendigungsverfahren
import AustrianLawLean.UrlG.Verjaehrung
import AustrianLawLean.EheG.Scheidung

/-!
# Fristen im Alltag: die Zeilen der Übersichtsseite

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Dokumentnummern der herangezogenen Paragraphen mit dem RIS abgeglichen: unverändert).
Die Wortlaute stehen in den jeweils importierten Modulen. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Jede Zeile der Tabellen auf der Seite „Fristen im Alltag“, deren Fristende in Lean gerechnet wird, ist ein Wert von `Zeile`. Die Dauer steht
einmal (`dauer`, bei zwei Fristen auch `zusatz`), der Beginn einmal (`beginn`), die Regel für freie Tage einmal (`frei`). Für jede Zeile
beweist ein Satz, dass das Fristende der Fachfunktion die Dauer aus der Tabelle verwendet (`wirkt_…`), und `frei_passt_…`, was die
Fachfunktion macht, wenn die Frist rechnerisch am 24. Dezember 2026 (Donnerstag) endet. Je Lebensbereich ein durchgerechnetes Beispiel
(`beispiel`, `beispiel_…`). Die Test-Datei vergleicht die Seite mit diesem Modul.

## Befunde

* Drei Regeln für den 24. Dezember stehen nebeneinander: Verwaltung und Finanzamt verschieben ihn (§ 33 Abs 2 AVG, § 108 Abs 3 BAO), die
  Zivilprozessordnung und die Fristen des bürgerlichen Rechts nicht (§ 126 Abs 2 ZPO, § 903 ABGB, Art 5 EuFrÜb); Notfristen im Rechtsmittel
  sind vom 24. Dezember bis 6. Jänner gehemmt (§ 222 ZPO).

## Nicht modelliert

* Fristen ohne gerechnetes Fristende: Versicherung (§ 5c VersVG), Garantie, Probezeit, Kündigungsfristen im Dienstverhältnis, Erbantritt,
  befristete Miete (§ 29 Abs 2 MRG), Anfechtung der Entlassung (§ 106 ArbVG). Sie stehen auf der Seite ohne Verweis auf ein Modell.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zeilen der Übersichtsseite Fristen im Alltag | `dauer_passt_verwaltung`, `dauer_passt_gericht`, `frei_passt_verwaltung`, `frei_passt_gericht`, `frei_passt_privatrecht`

namespace AustrianLawLean.Alltagsfristen.Uebersicht

open AustrianLawLean
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Ende)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-- Die Zeilen der Tabellen mit gerechnetem Fristende, in der Reihenfolge der Seite. -/
inductive Zeile
  | bescheidbeschwerde
  | einspruchStrafverfuegung
  | anonymverfuegung
  | organmandat
  | vorstellung
  | vorlageantrag
  | finanzamtBeschwerde
  | finanzamtVorlage
  | arbeitnehmerveranlagung
  | zahlungsbefehl
  | klagebeantwortung
  | berufung
  | rekurs
  | wiedereinsetzung
  | onlineKauf
  | haustuerRuecktritt
  | kreditRuecktritt
  | gewaehrleistungWare
  | gewaehrleistungImmobilie
  | mieterKuendigung
  | aufkuendigungEinwendungen
  | mietzinsUeberpruefung
  | kuendigungsanfechtung
  | urlaubVerjaehrt
  | pflichtteil
  | scheidungVerschulden
  | anfechtungIrrtum
  | schadenersatz
  | rechnungen
  | allgemeineVerjaehrung
  deriving DecidableEq, Repr

/-- Dauer einer Frist. -/
inductive Dauer
  | tage (n : Nat)
  | wochen (n : Nat)
  | monate (n : Nat)
  | jahre (n : Nat)
  deriving DecidableEq, Repr

/-- Die Zahl der Dauer (Einheit nach dem Konstruktor). -/
def Dauer.zahl : Dauer → Nat
  | .tage n | .wochen n | .monate n | .jahre n => n

/-- Die Dauer der Zeile (bei zwei Fristen die erste). -/
def dauer : Zeile → Dauer
  | .bescheidbeschwerde => .wochen 4
  | .einspruchStrafverfuegung => .wochen 2
  | .anonymverfuegung => .wochen 4
  | .organmandat => .wochen 2
  | .vorstellung => .wochen 2
  | .vorlageantrag => .wochen 2
  | .finanzamtBeschwerde => .monate 1
  | .finanzamtVorlage => .monate 1
  | .arbeitnehmerveranlagung => .jahre 5
  | .zahlungsbefehl => .wochen 4
  | .klagebeantwortung => .wochen 4
  | .berufung => .wochen 4
  | .rekurs => .tage 14
  | .wiedereinsetzung => .tage 14
  | .onlineKauf => .tage 14
  | .haustuerRuecktritt => .tage 14
  | .kreditRuecktritt => .tage 14
  | .gewaehrleistungWare => .jahre 2
  | .gewaehrleistungImmobilie => .jahre 3
  | .mieterKuendigung => .monate 1
  | .aufkuendigungEinwendungen => .wochen 4
  | .mietzinsUeberpruefung => .jahre 3
  | .kuendigungsanfechtung => .wochen 2
  | .urlaubVerjaehrt => .jahre 2
  | .pflichtteil => .jahre 3
  | .scheidungVerschulden => .monate 6
  | .anfechtungIrrtum => .jahre 3
  | .schadenersatz => .jahre 3
  | .rechnungen => .jahre 3
  | .allgemeineVerjaehrung => .jahre 30

/-- Der rechnerische letzte Tag der Dauer ab dem Tag `s` (ohne Verschiebung an freien Tagen). -/
def Dauer.ab (s : Datum) : Dauer → Datum
  | .tage n => Datum.ofTag (s.toTag + n)
  | .wochen n => Datum.ofTag (s.toTag + 7 * n)
  | .monate n => s.plusMonate n
  | .jahre n => s.plusJahre n

/-- Eine zweite Frist der Zeile: danach noch (Gewährleistung), oder spätestens (Höchstfrist). -/
inductive Zusatz
  | keiner
  | danach (d : Dauer)
  | hoechstens (d : Dauer)
  deriving DecidableEq, Repr

def zusatz : Zeile → Zusatz
  | .gewaehrleistungWare | .gewaehrleistungImmobilie => .danach (.monate 3)
  | .pflichtteil | .schadenersatz => .hoechstens (.jahre 30)
  | .scheidungVerschulden => .hoechstens (.jahre 10)
  | _ => .keiner

/-- Die Frist, die nach der ersten läuft. -/
def Zusatz.nach : Zusatz → Option Dauer
  | .danach d => some d
  | _ => none

/-- Die Höchstfrist. -/
def Zusatz.hoechst : Zusatz → Option Dauer
  | .hoechstens d => some d
  | _ => none

/-- Womit die Frist beginnt. -/
inductive Beginn
  | zustellung
  | ausfertigung
  | uebergabeMandat
  | bekanntgabe
  | zustellungUrteil
  | wegfallHindernis
  | erhaltWare
  | urkunde
  | vertragOderInfo
  | uebergabeSache
  | kuendigungstermin
  | mietzinsvereinbarung
  | zugangKuendigung
  | urlaubsjahrEnde
  | kenntnis
  /-- § 1487 ABGB nennt keinen Beginn. -/
  | nichtGenannt
  | rechnung
  | nichtgebrauch
  | jahresende
  deriving DecidableEq, Repr

def beginn : Zeile → Beginn
  | .bescheidbeschwerde | .einspruchStrafverfuegung | .vorstellung | .vorlageantrag => .zustellung
  | .anonymverfuegung => .ausfertigung
  | .organmandat => .uebergabeMandat
  | .finanzamtBeschwerde | .finanzamtVorlage => .bekanntgabe
  | .arbeitnehmerveranlagung => .jahresende
  | .zahlungsbefehl | .klagebeantwortung | .rekurs | .aufkuendigungEinwendungen => .zustellung
  | .berufung => .zustellungUrteil
  | .wiedereinsetzung => .wegfallHindernis
  | .onlineKauf => .erhaltWare
  | .haustuerRuecktritt => .urkunde
  | .kreditRuecktritt => .vertragOderInfo
  | .gewaehrleistungWare | .gewaehrleistungImmobilie => .uebergabeSache
  | .mieterKuendigung => .kuendigungstermin
  | .mietzinsUeberpruefung => .mietzinsvereinbarung
  | .kuendigungsanfechtung => .zugangKuendigung
  | .urlaubVerjaehrt => .urlaubsjahrEnde
  | .pflichtteil | .scheidungVerschulden | .schadenersatz => .kenntnis
  | .anfechtungIrrtum => .nichtGenannt
  | .rechnungen => .rechnung
  | .allgemeineVerjaehrung => .nichtgebrauch

/-- Was mit dem Ende geschieht, wenn es auf einen freien Tag fällt. -/
inductive Frei
  /-- Samstag, Sonntag, Feiertag, Karfreitag und 24. Dezember: nächster Werktag. -/
  | auchHeiligabend
  /-- Samstag, Sonntag, Feiertag (Karfreitag): nächster Werktag, der 24. Dezember nicht. -/
  | ohneHeiligabend
  /-- Wie `ohneHeiligabend`, dazu Hemmung vom 15. Juli bis 17. August und 24. Dezember bis 6. Jänner. -/
  | ruht
  /-- Keine Verschiebung. -/
  | keine
  /-- Im Modell nicht gerechnet. -/
  | nichtErfasst
  deriving DecidableEq, Repr

def frei : Zeile → Frei
  | .bescheidbeschwerde | .einspruchStrafverfuegung | .anonymverfuegung | .organmandat | .vorstellung | .vorlageantrag
  | .finanzamtBeschwerde | .finanzamtVorlage | .kuendigungsanfechtung => .auchHeiligabend
  | .zahlungsbefehl | .klagebeantwortung | .wiedereinsetzung | .aufkuendigungEinwendungen => .ohneHeiligabend
  | .berufung | .rekurs => .ruht
  | .onlineKauf | .haustuerRuecktritt | .gewaehrleistungWare | .gewaehrleistungImmobilie | .mietzinsUeberpruefung
  | .urlaubVerjaehrt | .pflichtteil | .scheidungVerschulden | .anfechtungIrrtum | .schadenersatz | .rechnungen
  | .allgemeineVerjaehrung => .ohneHeiligabend
  | .mieterKuendigung => .keine
  | .arbeitnehmerveranlagung | .kreditRuecktritt => .nichtErfasst

/-! ## Die Fristen der Zeilen sind die der Fachfunktionen -/

/-- Verwaltung: die Funktionen verwenden die Dauer der Tabelle. -/
theorem wirkt_verwaltung (k : AVG.Fristen.Kalender) (b : Tag) (z : Tag) :
    VwGVG.Beschwerde.beschwerdefristEnde k .bescheid b = AVG.Fristen.fristEndeWochen k b (dauer .bescheidbeschwerde).zahl ∧
    VStG.Strafverfahren.einspruchRechtzeitig k b z =
      decide (z ≤ AVG.Fristen.fristEndeWochen k b (dauer .einspruchStrafverfuegung).zahl) ∧
    (VStG.Strafverfahren.anonymStatus k b (some z) = .bezahlt ↔ z ≤ AVG.Fristen.fristEndeWochen k b (dauer .anonymverfuegung).zahl) ∧
    VStG.Strafverfahren.organZahlungsfristEnde k b = AVG.Fristen.fristEndeWochen k b (dauer .organmandat).zahl ∧
    AVG.Erlassung.vorstellungsfristEnde k b = AVG.Fristen.fristEndeWochen k b (dauer .vorstellung).zahl ∧
    VwGVG.Vorverfahren.vorlageantragFristEnde k b = AVG.Fristen.fristEndeWochen k b (dauer .vorlageantrag).zahl := by
  refine ⟨rfl, rfl, ?_, rfl, rfl, rfl⟩
  simp only [VStG.Strafverfahren.anonymStatus, dauer, Dauer.zahl]
  split <;> simp_all

/-- Finanzamt: ein Monat (`BAO.monatsfristEnde`, Vorlageantrag ebenso). -/
theorem wirkt_finanzamt (k : AVG.Fristen.Kalender) (b : Tag) :
    BAO.Beschwerde.monatsfristEnde k b =
      BAO.Fristen.fristEnde k (.monate (dauer .finanzamtBeschwerde).zahl) (Datum.ofTag b) ∧
    BAO.Beschwerde.vorlageantragFristEnde k b =
      BAO.Fristen.fristEnde k (.monate (dauer .finanzamtVorlage).zahl) (Datum.ofTag b) := by
  exact ⟨rfl, rfl⟩

/-- Arbeitnehmerveranlagung: Antrag bis fünf Jahre nach dem Veranlagungsjahr. -/
theorem wirkt_veranlagung (j a : Nat) :
    EStG.Veranlagung.antragRechtzeitig j a = decide (a ≤ j + (dauer .arbeitnehmerveranlagung).zahl) := rfl

/-- Gericht: 4 Wochen (28 Tage) und 14 Tage. -/
theorem wirkt_gericht (k : Grundlagen.Fristende.Fristkalender) (l : ZPO.Fristberechnung125.Notfristlage) (z : Tag) :
    ZPO.Notfristen464.einspruchsfristEnde k z = ZPO.Mahnverfahren245.einspruchFristEnde k z ∧
    ZPO.Klage226.beantwortungsfristEnde k z = ZPO.Prozessfaehigkeitsmangel.gerichtlicheFristEnde k z (7 * (dauer .klagebeantwortung).zahl) ∧
    ZPO.Notfristen464.berufungsfristEnde464 k l z =
      ZPO.Fristberechnung125.notfristEndeTag k .berufung l z (7 * (dauer .berufung).zahl) ∧
    ZPO.Rekursverfahren521.rekursfristTage .anderer = (dauer .rekurs).zahl ∧
    ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde k z =
      Grundlagen.GerichtsfristFruehjahr2020.letzterTag
        (fun a => ZPO.Bevollmaechtigte34.tagesfristEnde k a (dauer .wiedereinsetzung).zahl) z ∧
    ZPO.Aufkuendigung560.einwendungsfristEnde562 k z =
      Grundlagen.GerichtsfristFruehjahr2020.letzterTag
        (fun a => ZPO.Bevollmaechtigte34.tagesfristEnde k a (7 * (dauer .aufkuendigungEinwendungen).zahl)) z :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Kauf: 14 Tage beim Online-, Haustür- und Kreditvertrag; Gewährleistung zwei Jahre (Ware) und drei (unbewegliche Sache), dann drei
    Monate Verjährung. -/
theorem wirkt_kauf (u : Datum) (k : Grundlagen.Fristende.Fristkalender) :
    FAGG.Ruecktrittsfrist.rechnerisch u .rechtzeitig = (u.toTag + (dauer .onlineKauf).zahl, u.toTag + (dauer .onlineKauf).zahl) ∧
    (u.toTag ≤ (Datum.plusMonate u 12).toTag →
      KSchG.RuecktrittFristende.rechnerisch .tageZuerst u (some u) = u.toTag + (dauer .haustuerRuecktritt).zahl) ∧
    VKrG.Verbraucherkredit.ruecktrittsfristTage = (dauer .kreditRuecktritt).zahl ∧
    VGG.Frist.fristEnde u (12 * (dauer .gewaehrleistungWare).zahl) = Datum.plusMonate u (12 * 2) ∧
    VGG.Frist.verjaehrungEnde u 24 .zivilrecht k =
      Grundlagen.Fristende.Regel.zivilrecht.ende k
        (Datum.plusMonate (VGG.Frist.fristEnde u 24) 3).toTag ∧
    ABGB.VerjaehrungHemmung.verjaehrungEnde .unbeweglich u =
      (Datum.plusMonate (Datum.plusJahre u (dauer .gewaehrleistungImmobilie).zahl) 3).toTag := by
  refine ⟨rfl, fun h => ?_, rfl, rfl, rfl, rfl⟩
  simp [KSchG.RuecktrittFristende.rechnerisch, h, dauer, Dauer.zahl]

/-- Wohnen: ein Monat Kündigungsfrist (monatlicher Zins), drei Jahre zur Überprüfung. -/
theorem wirkt_wohnen (k : Grundlagen.Fristende.Fristkalender) (v a : Datum) :
    ZPO.Aufkuendigung560.kuendigungsfristMonate560 (.wohnungsmiete true) = (dauer .mieterKuendigung).zahl ∧
    MRG.Mietzins.geltendmachungRechtzeitig k (some false) v .laeuft a false =
      Grundlagen.MaterielleFrist.neinWirdOffen
        (Grundlagen.MaterielleFrist.inFrist k
          (Datum.plusJahre (MRG.Mietzins.fristbeginnAbs8 v) (dauer .mietzinsUeberpruefung).zahl) a) false :=
  ⟨rfl, rfl⟩

/-- Arbeit, Familie, Schaden: die Zahlen der übrigen Zeilen. -/
theorem wirkt_uebrige (d : Datum) :
    UrlG.Verjaehrung.letzterTagMonate d 0 = d.plusMonate (12 * (dauer .urlaubVerjaehrt).zahl) ∧
    ABGB.VerjaehrungKurzeFristen.endeKurz ⟨d, some d, false, false⟩ = some (Datum.plusJahre d (dauer .pflichtteil).zahl) ∧
    ABGB.VerjaehrungKurzeFristen.endeLang ⟨d, none, true, false⟩ = Datum.plusJahre d 30 ∧
    EheG.Scheidung.sechsMonateEnde57 d 0 none = d.plusMonate (dauer .scheidungVerschulden).zahl ∧
    EheG.Scheidung.zehnJahreEnde57 d = d.plusJahre 10 ∧
    ABGB.Verjaehrung.Frist.anfechtung.jahre = (dauer .anfechtungIrrtum).zahl ∧
    ABGB.Verjaehrung.Frist.schadenersatz.jahre = (dauer .schadenersatz).zahl ∧
    ABGB.Verjaehrung.Frist.geschaeftlicheForderung.jahre = (dauer .rechnungen).zahl ∧
    ABGB.Verjaehrung.Frist.dreissig.jahre = (dauer .allgemeineVerjaehrung).zahl := by
  refine ⟨rfl, rfl, rfl, ?_, rfl, rfl, rfl, rfl, rfl⟩
  simp [EheG.Scheidung.sechsMonateEnde57, EheG.Scheidung.tageSpaeter, dauer, Dauer.zahl]

/-- Kündigungsanfechtung: die Frist ist die Wochenfrist des § 105 ArbVG mit der Dauer der Tabelle. -/
theorem wirkt_anfechtung (k : AVG.Fristen.Kalender) (v z : Datum) :
    ArbVG.Kuendigungsverfahren.anfechtungsfrist k .betriebsratBesteht .arbeitnehmer .keineStellungnahme false v z =
      .bis (Datum.ofTag (AVG.Fristen.fristEndeWochen k z.toTag (dauer .kuendigungsanfechtung).zahl)) := rfl

/-! ## Zahl und Einheit der Tabelle an den Fachfunktionen, an festen Tagen -/

/-- Verwaltung und Finanzamt, Zustellung am Montag, 11. Jänner 2027: Die Frist endet genau nach der Dauer der Tabelle. -/
theorem dauer_passt_verwaltung :
    VwGVG.Beschwerde.beschwerdefristEnde AVG.Fristen.kalender2026 .bescheid (tagNr 2027 1 11) =
      ((dauer .bescheidbeschwerde).ab ⟨2027, 1, 11⟩).toTag ∧
    VStG.Strafverfahren.einspruchRechtzeitig AVG.Fristen.kalender2026 (tagNr 2027 1 11)
      ((dauer .einspruchStrafverfuegung).ab ⟨2027, 1, 11⟩).toTag = true ∧
    VStG.Strafverfahren.einspruchRechtzeitig AVG.Fristen.kalender2026 (tagNr 2027 1 11)
      (((dauer .einspruchStrafverfuegung).ab ⟨2027, 1, 11⟩).toTag + 1) = false ∧
    VStG.Strafverfahren.anonymStatus AVG.Fristen.kalender2026 (tagNr 2027 1 11)
      (some ((dauer .anonymverfuegung).ab ⟨2027, 1, 11⟩).toTag) = .bezahlt ∧
    VStG.Strafverfahren.anonymStatus AVG.Fristen.kalender2026 (tagNr 2027 1 11)
      (some (((dauer .anonymverfuegung).ab ⟨2027, 1, 11⟩).toTag + 1)) = .gegenstandslos ∧
    VStG.Strafverfahren.organZahlungsfristEnde AVG.Fristen.kalender2026 (tagNr 2027 1 11) =
      ((dauer .organmandat).ab ⟨2027, 1, 11⟩).toTag ∧
    AVG.Erlassung.vorstellungsfristEnde AVG.Fristen.kalender2026 (tagNr 2027 1 11) = ((dauer .vorstellung).ab ⟨2027, 1, 11⟩).toTag ∧
    VwGVG.Vorverfahren.vorlageantragFristEnde AVG.Fristen.kalender2026 (tagNr 2027 1 11) =
      ((dauer .vorlageantrag).ab ⟨2027, 1, 11⟩).toTag ∧
    BAO.Beschwerde.monatsfristEnde AVG.Fristen.kalender2026 (tagNr 2027 1 11) =
      ((dauer .finanzamtBeschwerde).ab ⟨2027, 1, 11⟩).toTag ∧
    BAO.Beschwerde.vorlageantragFristEnde AVG.Fristen.kalender2026 (tagNr 2027 1 11) =
      ((dauer .finanzamtVorlage).ab ⟨2027, 1, 11⟩).toTag ∧
    EStG.Veranlagung.antragRechtzeitig 2027 ((dauer .arbeitnehmerveranlagung).ab ⟨2027, 12, 31⟩).jahr = true ∧
    EStG.Veranlagung.antragRechtzeitig 2027 (((dauer .arbeitnehmerveranlagung).ab ⟨2027, 12, 31⟩).jahr + 1) = false := by
  decide +kernel

/-- Zivilprozess, Zustellung am Montag, 11. Jänner 2027. -/
theorem dauer_passt_gericht :
    ZPO.Notfristen464.einspruchsfristEnde Grundlagen.Fristende.kalender2026 (tagNr 2027 1 11) =
      ((dauer .zahlungsbefehl).ab ⟨2027, 1, 11⟩).toTag ∧
    ZPO.Klage226.beantwortungsfristEnde Grundlagen.Fristende.kalender2026 (tagNr 2027 1 11) =
      ((dauer .klagebeantwortung).ab ⟨2027, 1, 11⟩).toTag ∧
    ZPO.Notfristen464.berufungsfristEnde464 Grundlagen.Fristende.kalender2026 ZPO.Fristberechnung125.Notfristlage.gewoehnlich
      (tagNr 2027 1 11) = ((dauer .berufung).ab ⟨2027, 1, 11⟩).toTag ∧
    ZPO.Rekursverfahren521.rekursfristEnde Grundlagen.Fristende.kalender2026 ZPO.Fristberechnung125.Notfristlage.gewoehnlich .anderer
      (tagNr 2027 1 11) = ((dauer .rekurs).ab ⟨2027, 1, 11⟩).toTag ∧
    ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde Grundlagen.Fristende.kalender2026 (tagNr 2027 1 11) =
      ((dauer .wiedereinsetzung).ab ⟨2027, 1, 11⟩).toTag ∧
    ZPO.Aufkuendigung560.einwendungsfristEnde562 Grundlagen.Fristende.kalender2026 (tagNr 2027 1 11) =
      ((dauer .aufkuendigungEinwendungen).ab ⟨2027, 1, 11⟩).toTag := by decide +kernel

/-- Kauf, Wohnen, Arbeit: Beginn am 11. Jänner 2027 (Aufkündigung: Zustellung am 31. Dezember 2026), samt der Zusatzfrist der Gewährleistung. -/
theorem dauer_passt_vertrag :
    FAGG.Ruecktrittsfrist.rechnerisch ⟨2027, 1, 11⟩ .rechtzeitig =
      (((dauer .onlineKauf).ab ⟨2027, 1, 11⟩).toTag, ((dauer .onlineKauf).ab ⟨2027, 1, 11⟩).toTag) ∧
    KSchG.RuecktrittFristende.rechnerisch .tageZuerst ⟨2027, 1, 11⟩ (some ⟨2027, 1, 11⟩) =
      ((dauer .haustuerRuecktritt).ab ⟨2027, 1, 11⟩).toTag ∧
    Datum.ofTag (tagNr 2027 1 11 + VKrG.Verbraucherkredit.ruecktrittsfristTage) = (dauer .kreditRuecktritt).ab ⟨2027, 1, 11⟩ ∧
    VGG.Frist.fristEnde ⟨2027, 1, 11⟩ 24 = (dauer .gewaehrleistungWare).ab ⟨2027, 1, 11⟩ ∧
    (zusatz .gewaehrleistungWare).nach.map (fun d => Grundlagen.Fristende.Ende.am (d.ab ((dauer .gewaehrleistungWare).ab ⟨2027, 1, 11⟩)).toTag) =
      some (VGG.Frist.verjaehrungEnde ⟨2027, 1, 11⟩ 24) ∧
    (zusatz .gewaehrleistungImmobilie).nach.map (fun d => (d.ab ((dauer .gewaehrleistungImmobilie).ab ⟨2027, 1, 11⟩)).toTag) =
      some (ABGB.VerjaehrungHemmung.verjaehrungEnde .unbeweglich ⟨2027, 1, 11⟩) ∧
    (dauer .mieterKuendigung).ab ⟨2026, 12, 31⟩ = ⟨2027, 1, 31⟩ ∧
    ZPO.Aufkuendigung560.letzterZustelltag560 (.wohnungsmiete true) ⟨2027, 1, 31⟩ = .am (tagNr 2026 12 31) ∧
    MRG.Mietzins.geltendmachungRechtzeitig argKalender (some false) ⟨2027, 1, 11⟩ .laeuft
      ((dauer .mietzinsUeberpruefung).ab ⟨2027, 1, 11⟩) false = .ja ∧
    MRG.Mietzins.geltendmachungRechtzeitig argKalender (some false) ⟨2027, 1, 11⟩ .laeuft
      (Datum.ofTag (((dauer .mietzinsUeberpruefung).ab ⟨2027, 1, 11⟩).toTag + 1)) false = .nein ∧
    ArbVG.Kuendigungsverfahren.anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false
      ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = .bis ((dauer .kuendigungsanfechtung).ab ⟨2027, 1, 11⟩) ∧
    UrlG.Verjaehrung.letzterTagMonate ⟨2027, 1, 11⟩ 0 = (dauer .urlaubVerjaehrt).ab ⟨2027, 1, 11⟩ := by decide +kernel

/-- Familie, Schaden, Verjährung: kurze Frist und Höchstfrist. -/
theorem dauer_passt_verjaehrung :
    ABGB.VerjaehrungKurzeFristen.endeKurz ⟨⟨2027, 1, 11⟩, some ⟨2027, 1, 11⟩, false, false⟩ =
      some ((dauer .pflichtteil).ab ⟨2027, 1, 11⟩) ∧
    (zusatz .pflichtteil).hoechst.map (fun d => d.ab ⟨2027, 1, 11⟩) =
      some (ABGB.VerjaehrungKurzeFristen.endeLang ⟨⟨2027, 1, 11⟩, none, true, false⟩) ∧
    EheG.Scheidung.sechsMonateEnde57 ⟨2027, 1, 11⟩ 0 none = (dauer .scheidungVerschulden).ab ⟨2027, 1, 11⟩ ∧
    (zusatz .scheidungVerschulden).hoechst.map (fun d => d.ab ⟨2027, 1, 11⟩) = some (EheG.Scheidung.zehnJahreEnde57 ⟨2027, 1, 11⟩) ∧
    dauer .anfechtungIrrtum = .jahre ABGB.Verjaehrung.Frist.anfechtung.jahre ∧
    dauer .schadenersatz = .jahre ABGB.Verjaehrung.Frist.schadenersatz.jahre ∧
    (zusatz .schadenersatz).hoechst = some (.jahre ABGB.Verjaehrung.Frist.dreissig.jahre) ∧
    dauer .rechnungen = .jahre ABGB.Verjaehrung.Frist.geschaeftlicheForderung.jahre ∧
    dauer .allgemeineVerjaehrung = .jahre ABGB.Verjaehrung.Frist.dreissig.jahre := by decide +kernel

/-! ## Der 24. Dezember 2026 (Donnerstag) -/

/-- Letzter Tag nach der Regel der Zeile, wenn die Frist rechnerisch am 24. Dezember 2026 endet. -/
def Frei.nachHeiligabend : Frei → Option Tag
  | .auchHeiligabend => some (tagNr 2026 12 28)
  | .ohneHeiligabend => some (tagNr 2026 12 24)
  | .ruht => some (tagNr 2027 1 7)
  | .keine | .nichtErfasst => none

/-- Verwaltung, Finanzamt, Kündigungsanfechtung: Was die Fachfunktion rechnet, entspricht der Spalte „Freie Tage“. -/
theorem frei_passt_verwaltung :
    some (VwGVG.Beschwerde.beschwerdefristEnde AVG.Fristen.kalender2026 .bescheid (tagNr 2026 11 26)) =
      (frei .bescheidbeschwerde).nachHeiligabend ∧
    (frei .einspruchStrafverfuegung).nachHeiligabend.map
      (VStG.Strafverfahren.einspruchRechtzeitig AVG.Fristen.kalender2026 (tagNr 2026 12 10)) = some true ∧
    (frei .anonymverfuegung).nachHeiligabend.map
      (fun t => VStG.Strafverfahren.anonymStatus AVG.Fristen.kalender2026 (tagNr 2026 11 26) (some t)) = some .bezahlt ∧
    some (VStG.Strafverfahren.organZahlungsfristEnde AVG.Fristen.kalender2026 (tagNr 2026 12 10)) =
      (frei .organmandat).nachHeiligabend ∧
    some (AVG.Erlassung.vorstellungsfristEnde AVG.Fristen.kalender2026 (tagNr 2026 12 10)) = (frei .vorstellung).nachHeiligabend ∧
    some (VwGVG.Vorverfahren.vorlageantragFristEnde AVG.Fristen.kalender2026 (tagNr 2026 12 10)) =
      (frei .vorlageantrag).nachHeiligabend ∧
    some (BAO.Beschwerde.monatsfristEnde AVG.Fristen.kalender2026 (tagNr 2026 11 24)) = (frei .finanzamtBeschwerde).nachHeiligabend ∧
    some (BAO.Beschwerde.vorlageantragFristEnde AVG.Fristen.kalender2026 (tagNr 2026 11 24)) =
      (frei .finanzamtVorlage).nachHeiligabend ∧
    (frei .kuendigungsanfechtung).nachHeiligabend.map (fun t => ArbVG.Kuendigungsverfahren.AnfechtungsFrist.bis (Datum.ofTag t)) =
      some (ArbVG.Kuendigungsverfahren.anfechtungsfrist AVG.Fristen.kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false
        ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩) := by decide +kernel

/-- Zivilprozess: Der 24. Dezember bleibt Endtag (Einspruch, Klagebeantwortung, Wiedereinsetzung, Einwendungen); Berufung und Rekurs sind
    gehemmt und enden im Jänner. -/
theorem frei_passt_gericht :
    some (ZPO.Notfristen464.einspruchsfristEnde Grundlagen.Fristende.kalender2026 (tagNr 2026 11 26)) =
      (frei .zahlungsbefehl).nachHeiligabend ∧
    some (ZPO.Klage226.beantwortungsfristEnde Grundlagen.Fristende.kalender2026 (tagNr 2026 11 26)) =
      (frei .klagebeantwortung).nachHeiligabend ∧
    some (ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde Grundlagen.Fristende.kalender2026 (tagNr 2026 12 10)) =
      (frei .wiedereinsetzung).nachHeiligabend ∧
    some (ZPO.Aufkuendigung560.einwendungsfristEnde562 Grundlagen.Fristende.kalender2026 (tagNr 2026 11 26)) =
      (frei .aufkuendigungEinwendungen).nachHeiligabend ∧
    some (ZPO.Notfristen464.berufungsfristEnde464 Grundlagen.Fristende.kalender2026 ZPO.Fristberechnung125.Notfristlage.gewoehnlich
      (tagNr 2026 11 26)) = (frei .berufung).nachHeiligabend ∧
    some (ZPO.Rekursverfahren521.rekursfristEnde Grundlagen.Fristende.kalender2026 ZPO.Fristberechnung125.Notfristlage.gewoehnlich .anderer
      (tagNr 2026 12 10)) = (frei .rekurs).nachHeiligabend := by decide +kernel

/-- Bürgerliches Recht: Der 24. Dezember bleibt Endtag, der 28. ist zu spät. Die Verjährung wegen Irrtums, von Rechnungen und die lange
    Verjährung prüft dieselbe Funktion `inKlagefrist`. -/
theorem frei_passt_privatrecht :
    FAGG.Ruecktrittsfrist.fristende argKalender ⟨2026, 12, 10⟩ .dienstleistung .rechtzeitig =
      (frei .onlineKauf).nachHeiligabend.map .am ∧
    (frei .haustuerRuecktritt).nachHeiligabend = some (tagNr 2026 12 24) ∧
    KSchG.RuecktrittFristende.rechtzeitig ⟨2026, 12, 10⟩ .keineWare (some ⟨2026, 12, 10⟩) ⟨2026, 12, 24⟩ = some .ja ∧
    KSchG.RuecktrittFristende.rechtzeitig ⟨2026, 12, 10⟩ .keineWare (some ⟨2026, 12, 10⟩) ⟨2026, 12, 28⟩ = some .nein ∧
    some (VGG.Frist.verjaehrungEnde ⟨2024, 9, 24⟩ 24) = (frei .gewaehrleistungWare).nachHeiligabend.map .am ∧
    (frei .gewaehrleistungImmobilie).nachHeiligabend = some (ABGB.VerjaehrungHemmung.verjaehrungEnde .unbeweglich ⟨2023, 9, 24⟩) ∧
    ABGB.VerjaehrungHemmung.rechtzeitigZivil argKalender
      (ABGB.VerjaehrungHemmung.verjaehrungEnde .unbeweglich ⟨2023, 9, 24⟩) (tagNr 2026 12 28) = .nein ∧
    (frei .mietzinsUeberpruefung).nachHeiligabend = some (tagNr 2026 12 24) ∧
    MRG.Mietzins.geltendmachungRechtzeitig argKalender (some false) ⟨2023, 12, 24⟩ .laeuft ⟨2026, 12, 28⟩ false = .nein ∧
    (frei .urlaubVerjaehrt).nachHeiligabend = some (tagNr 2026 12 24) ∧
    UrlG.Verjaehrung.verjaehrt argKalender ⟨2024, 12, 24⟩ ⟨2026, 12, 28⟩ none false = .ja ∧
    (frei .pflichtteil).nachHeiligabend = some (tagNr 2026 12 24) ∧
    (frei .schadenersatz).nachHeiligabend = some (tagNr 2026 12 24) ∧
    (frei .anfechtungIrrtum).nachHeiligabend = some (tagNr 2026 12 24) ∧
    (frei .rechnungen).nachHeiligabend = some (tagNr 2026 12 24) ∧
    (frei .allgemeineVerjaehrung).nachHeiligabend = some (tagNr 2026 12 24) ∧
    ABGB.VerjaehrungKlage.inKlagefrist argKalender ⟨2023, 12, 24⟩ ⟨2026, 12, 24⟩ ⟨2026, 12, 28⟩ = .nein ∧
    (frei .scheidungVerschulden).nachHeiligabend = some (tagNr 2026 12 24) ∧
    EheG.Scheidung.verschuldensklageZulaessig argKalender ⟨2026, 6, 24⟩ 0 none ⟨2026, 6, 1⟩ ⟨2026, 12, 28⟩ false = .nein := by
  decide +kernel

/-- Die Aufkündigungsfrist rückt nicht: Zum 31. August 2027 ist der letzte Tag der Zustellung Samstag, der 31. Juli. -/
theorem frei_passt_kuendigung :
    (frei .mieterKuendigung).nachHeiligabend = none ∧
    ZPO.Aufkuendigung560.letzterZustelltag560 (.wohnungsmiete true) ⟨2027, 8, 31⟩ = .am (tagNr 2027 7 31) := by decide +kernel

/-- Samstag, 5. Dezember 2026: Wo verschoben wird, ist es der Montag, 7. Dezember; die Kündigung zum Monatsletzten rückt nie (§ 560 ZPO
    „ohne Rücksicht auf Sonn- und Feiertage“). -/
theorem samstag_rueckt_oder_nicht :
    VStG.Strafverfahren.organZahlungsfristEnde AVG.Fristen.kalender2026 (tagNr 2026 11 21) = tagNr 2026 12 7 ∧
    ZPO.Notfristen464.einspruchsfristEnde Grundlagen.Fristende.kalender2026 (tagNr 2026 11 7) = tagNr 2026 12 7 ∧
    FAGG.Ruecktrittsfrist.fristende argKalender ⟨2026, 11, 21⟩ .dienstleistung .rechtzeitig = some (.am (tagNr 2026 12 7)) ∧
    ZPO.Aufkuendigung560.letzterZustelltag560 (.wohnungsmiete true) ⟨2027, 1, 31⟩ = .am (tagNr 2026 12 31) := by decide +kernel

/-! ## Ein Beispiel je Lebensbereich -/

/-- Die Lebensbereiche der Seite. -/
inductive Bereich
  | behoerde
  | gericht
  | kauf
  | wohnen
  | arbeit
  | familie
  | schaden
  deriving DecidableEq, Repr

/-- Beginn und letzter Tag des Beispiels je Bereich. -/
def beispiel : Bereich → Datum × Datum
  | .behoerde => (⟨2026, 12, 10⟩, ⟨2026, 12, 28⟩)
  | .gericht => (⟨2026, 11, 26⟩, ⟨2027, 1, 7⟩)
  | .kauf => (⟨2027, 3, 12⟩, ⟨2027, 3, 30⟩)
  | .wohnen => (⟨2027, 1, 31⟩, ⟨2026, 12, 31⟩)
  | .arbeit => (⟨2024, 12, 31⟩, ⟨2026, 12, 31⟩)
  | .familie => (⟨2027, 3, 10⟩, ⟨2030, 3, 10⟩)
  | .schaden => (⟨2026, 12, 3⟩, ⟨2029, 12, 3⟩)

/-- Strafverfügung, zugestellt am 10. Dezember 2026: zwei Wochen enden rechnerisch am 24., der Einspruch ist bis 28. Dezember rechtzeitig. -/
theorem beispiel_behoerde :
    AVG.Fristen.fristEndeWochen AVG.Fristen.kalender2026 (beispiel .behoerde).1.toTag (dauer .einspruchStrafverfuegung).zahl =
      (beispiel .behoerde).2.toTag ∧
    VStG.Strafverfahren.einspruchRechtzeitig AVG.Fristen.kalender2026 (beispiel .behoerde).1.toTag (tagNr 2026 12 29) = false := by
  decide +kernel

/-- Urteil, zugestellt am 26. November 2026: Die Berufungsfrist ist vom 24. Dezember bis 6. Jänner gehemmt und endet am 7. Jänner 2027. -/
theorem beispiel_gericht :
    ZPO.Notfristen464.berufungsfristEnde464 Grundlagen.Fristende.kalender2026 ZPO.Fristberechnung125.Notfristlage.gewoehnlich
      (beispiel .gericht).1.toTag = (beispiel .gericht).2.toTag := by decide +kernel

/-- Online-Kauf, Ware am Freitag, 12. März 2027: 14 Tage enden am Karfreitag, 26. März; ist der Karfreitag notifiziert, rückt das Ende auf
    Dienstag, 30. März. Offen ist nur, ob er noch als notifiziert gilt. -/
theorem beispiel_kauf :
    (FAGG.Ruecktrittsfrist.fristende argKalender (beispiel .kauf).1 (.ware (some (beispiel .kauf).1)) .rechtzeitig).map Ende.spaet =
      some (beispiel .kauf).2.toTag := by decide +kernel

/-- Aufkündigung zum 31. Jänner 2027 (Monatszins): Sie muss spätestens am 31. Dezember 2026 zugestellt sein. -/
theorem beispiel_wohnen :
    ZPO.Aufkuendigung560.letzterZustelltag560 (.wohnungsmiete true) (beispiel .wohnen).1 = .am (beispiel .wohnen).2.toTag := by
  decide +kernel

/-- Urlaubsjahr bis 31. Dezember 2024: Am 31. Dezember 2026 ist der Urlaub noch nicht verjährt, am 4. Jänner 2027 schon. -/
theorem beispiel_arbeit :
    UrlG.Verjaehrung.verjaehrt argKalender (beispiel .arbeit).1 (beispiel .arbeit).2 none false = .nein ∧
    UrlG.Verjaehrung.verjaehrt argKalender (beispiel .arbeit).1 ⟨2027, 1, 4⟩ none false = .ja := by decide +kernel

/-- Todesfall am 10. März 2026, die Tatsachen waren schon bekannt: Die drei Jahre für den Pflichtteil beginnen frühestens ein Jahr nach dem
    Tod, am 10. März 2027, und enden am 10. März 2030. -/
theorem beispiel_familie :
    ABGB.VerjaehrungKurzeFristen.ende .wortlaut ⟨⟨2026, 3, 10⟩, some ⟨2026, 4, 1⟩, true, false⟩ = some (beispiel .familie).2 ∧
    ABGB.VerjaehrungKurzeFristen.kurzBeginn ⟨⟨2026, 3, 10⟩, some ⟨2026, 4, 1⟩, true, false⟩ = some (beispiel .familie).1 := by
  decide +kernel

/-- Unfall am 3. Dezember 2026, Schaden und Schädiger gleich bekannt: Klage bis 3. Dezember 2029. -/
theorem beispiel_schaden :
    ABGB.VerjaehrungSchadenersatz.klageRechtzeitig argKalender
      { handlung := (beispiel .schaden).1, schadenseintritt := (beispiel .schaden).1,
        schaden := { tatsaechlich := some (beispiel .schaden).1 }, schaediger := { tatsaechlich := some (beispiel .schaden).1 },
        ursache := { tatsaechlich := some (beispiel .schaden).1 }, geburt := .volljaehrig, hindernis := .keines }
      (beispiel .schaden).2 false = .ja ∧
    ABGB.VerjaehrungSchadenersatz.klageRechtzeitig argKalender
      { handlung := (beispiel .schaden).1, schadenseintritt := (beispiel .schaden).1,
        schaden := { tatsaechlich := some (beispiel .schaden).1 }, schaediger := { tatsaechlich := some (beispiel .schaden).1 },
        ursache := { tatsaechlich := some (beispiel .schaden).1 }, geburt := .volljaehrig, hindernis := .keines }
      ⟨2029, 12, 4⟩ false = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.Uebersicht
