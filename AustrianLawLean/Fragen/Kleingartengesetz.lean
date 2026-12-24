import AustrianLawLean.KlGG.Begriff
import AustrianLawLean.KlGG.Kuendigung
import AustrianLawLean.KlGG.Pachtzins
import AustrianLawLean.KlGG.Aufwendungen
import AustrianLawLean.KlGG.Uebertragung
import AustrianLawLean.KlGG.Einzelpacht
import AustrianLawLean.KlGG.Hemmung
import AustrianLawLean.KlGG.Uebergang

/-!
# Fragen: Kleingarten und Kleingartenpacht

Beispielfragen an die Module zum Kleingartengesetz (Begriff, Kündigung, Pachtzins, Aufwendungen, Übertragung, Einzelpacht, Hemmung,
Übergang).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kleingartengesetz

/-! ## Kleingarten und Kleingartenpacht -/

open KlGG.Begriff in
/-- **Frage:** Mein Pachtgarten in einer Kleingartenanlage hat 651 Quadratmeter und dient der Erholung. Ist das noch ein
    Kleingarten im Sinn des Kleingartengesetzes?
    **Antwort:** Nein, nach § 1 Abs 1 KlGG sind es höchstens 650 m². Bei 650 m² wäre es einer; ein höheres baurechtliches
    Höchstausmaß (§ 1 Abs 2) kann die Grenze anheben, das hängt von den Bauvorschriften vor Ort ab. Gerade 120 m² sind
    noch keiner, 121 m² schon. -/
theorem frage_groesse :
    istKleingarten { muster with flaecheM2 := 651 } = false ∧ istKleingarten { muster with flaecheM2 := 650 } = true ∧
    istKleingarten { muster with flaecheM2 := 120 } = false ∧ istKleingarten { muster with flaecheM2 := 121 } = true := by
  decide

open KlGG.Begriff in
/-- **Frage:** Mein Unterpachtvertrag über einen Kleingarten läuft auf fünf Jahre. Gilt er dann nur fünf Jahre?
    **Antwort:** Nein, nach § 2 KlGG gilt ein auf kürzere Zeit geschlossener Pachtvertrag als auf zehn Jahre geschlossen
    (fünf Jahre sind 60 Monate, es gelten 120). Ein Vertrag mit genau zehn Jahren bleibt, wie er ist. Nach einer Entscheidung
    des OGH (7 Ob 562/95, RS0075141) endet der auf zehn Jahre fingierte Vertrag nicht von selbst, sondern braucht eine Kündigung; das
    Modell folgt dem. Dieselbe Rechtssatzkette führt eine spätere Entscheidung (8 Ob 240/01d) als gegenteilig (keine Analogie zum MRG);
    wie weit der Widerspruch reicht, ist ohne ihren Volltext offen. -/
theorem frage_fuenf_jahre :
    geltendeDauerMonate (.bestimmt 60) = some 120 ∧ geltendeDauerMonate (.bestimmt 120) = some 120 ∧
    endetVonSelbst (.bestimmt 60) true = false := by
  decide

open KlGG.Kuendigung in
/-- **Frage:** Der Kleingärtnerverein als Generalpächter will meinen Unterpachtvertrag zum 31. März 2027 aufkündigen; die gerichtliche
    Kündigung wird mir am 31. Dezember 2026 zugestellt. Ist der Termin eingehalten?
    **Antwort:** Ja, nach § 12 Abs 1 KlGG gelten nur der 31. März und der 30. November als Termine, mit dreimonatiger Frist;
    ein Zugang am 31. Dezember reicht noch, ein Zugang am 1. Jänner 2027 nicht mehr. Wie die Frist zu zählen ist, sagt
    das Gesetz nicht (Lesart: Monatsfrist mit Klemmregel). Gekündigt werden darf nur gerichtlich (§ 12 Abs 5 mit § 7 Abs 1;
    ein bloßer Brief genügt nicht) und nur aus einem wichtigen Grund (§ 12 Abs 2); beides prüft das Modell nicht. -/
theorem frage_kuendigung_termin :
    unterpachtTerminGewahrt ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = true ∧
    unterpachtTerminGewahrt ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    terminNachFrist ⟨2027, 1, 1⟩ = ⟨2027, 11, 30⟩ := by
  decide

open KlGG.Kuendigung in
/-- **Frage:** Ich habe meinen Unterpachtzins trotz Mahnung per Einschreiben vom 15. Jänner 2027 noch nicht bezahlt. Darf mich
    der Verein am 16. Februar 2027 aus diesem Grund kündigen?
    **Antwort:** Ja, nach § 12 Abs 2 lit a KlGG ist ein Rückstand von mehr als einem Monat nach der Mahnung ein wichtiger Grund
    (am Montag, 15. Februar noch nicht). Die Kündigung muss aber gerichtlich erfolgen (§ 12 Abs 5 mit § 7 Abs 1) und wirkt nur zu einem
    der Termine des § 12 Abs 1: bei Zugang am 16. Februar 2027 frühestens zum 30. November 2027. Zahlen Sie vor Schluss der Verhandlung erster Instanz und trifft Sie kein grobes
    Verschulden, ist die Kündigung aufzuheben (§ 12 Abs 6). Ob das Verschulden grob war, ist eine Wertung; das Modell lässt sie
    offen. Fehlt eine dieser Voraussetzungen, sagt § 12 Abs 6 dazu nichts (Ergebnis offen, nicht „nein“): Die Kündigung kann dann aus
    anderen Gründen scheitern, das prüft das Modell nicht. Der Fristbeginn ab der Mahnung ist eine Lesart; zählt der Monat schon ab der
    Fälligkeit, ist der Rückstand früher länger als einen Monat (`rueckstandUeberFristW` gibt dazwischen `offen`). -/
theorem frage_rueckstand :
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ = .ja ∧
    unterpaechterRueckstandUeberFrist .zivilrecht beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = .nein ∧
    terminNachFrist ⟨2027, 2, 16⟩ = ⟨2027, 11, 30⟩ ∧
    aufhebungNachAbs5Abs6 true true .offen = .offen ∧ aufhebungNachAbs5Abs6 true true .nein = .ja := by
  decide

open KlGG.Kuendigung in
/-- **Frage:** Mein Vater, Unterpächter eines Kleingartens, ist am 31. Dezember 2026 gestorben. Kann ich noch am 1. März 2027
    schriftlich erklären, den Pachtvertrag fortzusetzen?
    **Antwort:** Ja, im Modell gerade noch. Nach § 15 Abs 1 KlGG muss die Erklärung binnen zwei Monaten nach dem Tod erfolgen;
    rechnerisch endet die Frist am 28. Februar 2027 (fehlender Tag: Monatsletzter). Das ist ein Sonntag, darum rückt das Ende auf
    Montag, 1. März (§ 903 Satz 3 ABGB, Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen). Am 2. März wäre es
    für Sie zu spät; hat auch sonst niemand rechtzeitig erklärt, ist der Unterpachtvertrag mit dem Tod aufgelöst (anders bei
    gemeinsamen Unterpächtern: § 15 Abs 1a, nicht modelliert). Erklären mehrere und einigen sie sich nicht, gehen Ehegatte und Kinder
    (auch Enkelkinder) vor, und unter ihnen, wer den Garten bewirtschaftet hat (RS0126069). -/
theorem frage_tod_unterpaechter :
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    eintrittsErklaerungRechtzeitig .zivilrecht beispielKalender ⟨2026, 12, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    inBetracht [⟨.ehegatte, false⟩, ⟨.enkel, true⟩] = [⟨.enkel, true⟩] := by
  decide

open KlGG.Pachtzins in
/-- **Frage:** Der Verein hat 1 000 Euro Kosten für die Anlage (Pachtzins, Abgaben, Verwaltung, gemeinsame Einrichtungen) auf
    die 5 000 Quadratmeter der in Unterpacht gegebenen Kleingärten verteilt. Darf er von mir bei 400 Quadratmetern 80,01 Euro verlangen?
    **Antwort:** Nein, nach § 11 Abs 1 und 2 KlGG höchstens den Flächenanteil, hier 80,00 Euro. Ein zu viel gezahlter
    Betrag ist drei Jahre ab der Leistung rückforderbar (§ 11 Abs 6), eine überhöhte Ablöse nur ein Jahr (§ 11 Abs 5). -/
theorem frage_flaechenanteil :
    betragZulaessig 8000 100000 400 5000 = true ∧ betragZulaessig 8001 100000 400 5000 = false ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ = .nein := by
  decide

/-! ## Kleingarten beenden, übergeben, Altverträge -/

section

open AustrianLawLean.Grundlagen
open AustrianLawLean.KlGG
open AustrianLawLean.KlGG.Aufwendungen
open AustrianLawLean.KlGG.Uebertragung

/-- **Frage:** Ich gebe meinen Unterpachtgarten auf. Ich habe vor Jahren Obstbäume um 500 Euro gesetzt, sie sind heute 800 Euro
    wert. Bekomme ich 800 Euro ersetzt?
    **Antwort:** Nein. Der Ersatz richtet sich nach dem gegenwärtigen Wert, höchstens aber nach dem wirklichen Aufwand
    (§ 16 Abs 1 KlGG): 500 Euro, wenn die Bäume notwendig oder nützlich sind. -/
theorem frage_obstbaeume :
    zuErsetzen { musterAufwand with wertCent := 80000, aufwandCent := 50000 } = .betrag 50000 := by
  decide

/-- **Frage:** Meine Hütte wurde zur Gänze entgegen den Bauvorschriften errichtet. Wird sie beim Ende der Pacht ersetzt?
    **Antwort:** Nein. Für Baulichkeiten gibt es Ersatz nur, wenn sie den Bauvorschriften entsprechend errichtet wurden
    (§ 16 Abs 1 KlGG). Entspricht nur ein Teil nicht, bleiben die vorschriftsgemäßen Bauteile ersatzfähig (RS0063743). -/
theorem frage_bauwidrige_huette (a : Aufwand) (h1 : a.baulichkeit = true) (h2 : a.bauvorschriftsgemaess = false) :
    zuErsetzen a = .keiner :=
  bauwidrig_nie_ersetzt a h1 h2

/-- **Frage:** Ich habe den Garten am 15. Mai 2027 zurückgegeben. Kann ich den Ersatz für meine Obstbäume noch am
    16. November 2027 einklagen?
    **Antwort:** Nein. Die Ersatzansprüche sind binnen sechs Monaten nach der Zurückstellung gerichtlich geltend zu machen
    (RS0063741 mit § 1097 ABGB); der 15. November 2027 ist der letzte Tag. Angenommen ist, dass die Klage an diesem Tag bei
    Gericht einlangt und die Frist weder gehemmt noch verzichtet ist. -/
theorem frage_klagefrist :
    klageRechtzeitig .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 15⟩ ⟨2027, 11, 16⟩ = .nein :=
  klgg_klagefrist_grenzen.2.1

/-- **Frage:** Die Unterpacht läuft aus und das Grundstück wird verbaut. Verliere ich den Ersatz schon dadurch?
    **Antwort:** Nein. Der Anspruch entfällt erst, wenn der Generalpächter außerdem erklärt, gegen die Entfernung der
    Aufwendungen keinen Einspruch zu erheben (§ 16 Abs 2 KlGG). -/
theorem frage_zeitablauf_ohne_erklaerung (a : Aufwand) (z v : Bool) : nachBeendigung a z v false = zuErsetzen a :=
  ohne_erklaerung_kein_entfall a z v

/-- **Frage:** Ich habe dem Vorgänger über den Generalpächter 1 500 Euro Ablöse gezahlt, dem Vorgänger wurden aber nur
    1 000 Euro Entschädigung geleistet. Kann ich die Differenz zurückfordern?
    **Antwort:** Ja, 500 Euro, innerhalb eines Jahres ab der Zahlung (§ 11 Abs 5 KlGG). Beispiel: gezahlt am 10. Mai 2027,
    zurückgefordert bis 10. Mai 2028 (Verschiebung nach Art 5 EuFrÜb als Lesart). -/
theorem frage_abloese_differenz :
    abloeseRueckforderung .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ 150000 100000
      = .betrag 50000 :=
  abloese_beispiel.1

/-- **Frage:** Darf ich meinen Kleingarten an meine Wahltochter übergeben, wenn der Generalpächter ohne wichtigen Grund
    ablehnt?
    **Antwort:** Ja, über das Gericht: Es kann die Zustimmung ersetzen (§ 14 Abs 2 KlGG), außer bei Eisenbahngrundstücken. Ob
    ein wichtiger Grund fehlt, ist vorausgesetzt, ebenso der Antrag des Unterpächters und dass keine Beschränkung des § 3
    entgegensteht; das Gericht „kann“ ersetzen. -/
theorem frage_uebergabe_wahlkind : ersetzungMoeglich ⟨2027, 1, 4⟩ false .wahlkind .nein = .moeglich := by decide

/-- **Frage:** Ich habe mit meiner Lebensgefährtin gemeinsam gepachtet. Muss sie nach meinem Tod den Eintritt erklären?
    **Antwort:** Nein, wenn sie beim Todesfall noch Ihre Lebensgefährtin ist: Sie setzt den Vertrag allein fort (§ 15 Abs 1a KlGG). -/
theorem frage_gemeinsam : nachTod ⟨2027, 1, 4⟩ 2 .ja = some .ueberlebenderSetztFort := by decide

/-- **Frage:** Ich pachte direkt vom Grundeigentümer und bin seit zwei Monaten nach einer Mahnung im Rückstand. Kann er mir
    deshalb kündigen?
    **Antwort:** Ja, nach der Lesart des Modells: § 18 verweist auf § 12 (Rückstand länger als ein Monat), nicht auf § 6 Abs 2
    lit d (drei Monate). Vorausgesetzt ist, dass das Gesetz auf Ihren Garten anzuwenden ist (nicht etwa in Gemeinden bis
    5 000 Einwohner, § 1 Abs 4 lit b) und eine Mahnung mit eingeschriebenem Brief nach Fälligkeit; fällig 1. März, Mahnung
    10. März 2027, Stichtag 20. Mai. Gekündigt wird gerichtlich zu den Terminen des § 12 Abs 1, und eine Nachzahlung kann die
    Kündigung nach § 12 Abs 6 aufheben. -/
theorem frage_einzelpacht_rueckstand :
    Einzelpacht.einzelpachtRueckstand .zivilrecht Kuendigung.beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 5, 20⟩ = .ja :=
  Einzelpacht.einzelpacht_rueckstand_frueher.1

/-- **Frage:** Ich streite mit dem Generalpächter vor Gericht über die Höhe des Pachtzinses. Läuft inzwischen die Verjährung
    meiner Rückforderung?
    **Antwort:** Nein. Die Verjährung ist gehemmt, solange das Verfahren anhängig ist (§ 11 Abs 6 KlGG): Beginnt es innerhalb
    der drei Jahre und dauert es an, ist der Anspruch an keinem Tag verjährt (gerechnet für Leistungen und Verfahren ab 2000). -/
theorem frage_hemmung (r : Fristende.Regel) (k : Fristende.Fristkalender) (l s : Datum) (v : Hemmung.Verfahren)
    (hl : 2000 ≤ l.jahr) (hb : 2000 ≤ v.beginn.jahr) (h1 : v.beginn.toTag ≤ Hemmung.rechnerischesEnde l)
    (h2 : Hemmung.rechnerischesEnde l ≤ (r.ende k (Hemmung.rechnerischesEnde l)).spaet) (h3 : v.ende = none) :
    Hemmung.rueckforderbar r k l s (some v) = .ja :=
  Hemmung.anhaengig_nie_verjaehrt r k l s v hl hb h1 h2 h3

/-- **Frage:** Mein Vertrag stammt von 1958 und läuft auf fünf Jahre. Gilt er als auf zehn Jahre geschlossen?
    **Antwort:** Nein. § 2 berührt Verträge nicht, die bei Inkrafttreten (10. Jänner 1959) schon bestanden (§ 20 Abs 1 KlGG);
    angenommen ist, dass er damals noch bestand und mit Zeitablauf endet. Ein Vertrag mit bedingtem Endtermin war schon durch
    die Kündigungsschutzverordnung auf unbestimmte Zeit umgeändert (RS0063672). -/
theorem frage_altvertrag :
    Uebergang.geltendeDauer (Uebergang.bestehtBeiInkrafttreten ⟨1958, 6, 1⟩ none) .nein (.bestimmt 60) = .monate 60 :=
  Uebergang.altvertrag_dauer.1

end

end AustrianLawLean.Fragen.Kleingartengesetz
