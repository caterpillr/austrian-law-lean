import AustrianLawLean.KlGG.Aufwendungen
import AustrianLawLean.KlGG.Uebertragung
import AustrianLawLean.KlGG.Einzelpacht
import AustrianLawLean.KlGG.Hemmung
import AustrianLawLean.KlGG.Uebergang

/-!
# Fragen: Kleingarten beenden, übergeben, Altverträge

Beispielfragen zum Kleingartengesetz. Die Antworten gelten im Modell und unter den genannten Annahmen. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.KleingartenNachtrag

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
  frist_grenzen.2.1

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

end AustrianLawLean.Fragen.KleingartenNachtrag
