import AustrianLawLean.NOeFwG.Funktionen
import AustrianLawLean.StmkFwG.Funktionen
import AustrianLawLean.OoeFwG.Funktionen
import AustrianLawLean.KtnFwG.Funktionen
import AustrianLawLean.VbgFwG.Funktionen

/-!
# Fragen: Feuerwehrgesetze der Länder (Funktionen, Fristen, Alter)

Beispielfragen an die Module `Funktionen` der Feuerwehrgesetze von Niederösterreich, Steiermark, Oberösterreich,
Kärnten und Vorarlberg. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeuerwehrFunktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Unsere Feuerwehr in Niederösterreich hat einen Unterabschnittsfeuerwehrkommandanten als Kommandanten.
Darf deshalb ein zweiter Kommandantenstellvertreter nachgewählt werden?
    **Antwort:** Nein, deshalb nicht. § 70 Abs 4 NÖ FG 2015 zählt die übergeordneten Funktionen auf; der
Unterabschnittsfeuerwehrkommandant ist nicht darunter. -/
theorem frage_noe_unterabschnitt :
    NOeFwG.Funktionen.zweiterStellvertreterWaehlbar (some .unterabschnittskommandant) none ⟨2027, 1, 1⟩ = some false := by decide +kernel

/-- **Frage:** Ich bin fachkundiger Laienrichter nach dem NÖ Feuerwehrgesetz, die volle Tagesgebühr beträgt 26,40 €.
Bekomme ich 40 €?
    **Antwort:** Ja. 150 % sind 39,60 €, aufgerundet auf volle Euro 40 € (§ 44 Abs 5). -/
theorem frage_noe_laienrichter : NOeFwG.Funktionen.aufwandsentschaedigung 2640 ⟨2027, 1, 1⟩ = some 4000 := by decide +kernel

/-- **Frage:** In unserer mit Bescheid vorgeschriebenen steirischen Betriebsfeuerwehr haben nur 40 % der Mitglieder ein
Dienstverhältnis nach § 10a Abs 1 Z 1 oder 3. Ist das zulässig?
    **Antwort:** Offen. Die Grenze ist 50 %; in begründeten Ausnahmefällen darf sie bis 30 % sinken (§ 10 Abs 3
StFWG). Ob ein solcher Fall vorliegt, ist eine Wertung. -/
theorem frage_stmk_quote :
    StmkFwG.Funktionen.quoteErfuellt true 40 100 .offen ⟨2027, 1, 1⟩ = some .offen := by decide +kernel

/-- **Frage:** Die Landesregierung hat unsere Wahlordnung am 15. Jänner 2026 bekommen und nichts gesagt. Gilt sie am
16. April 2026 als genehmigt (Steiermark)?
    **Antwort:** Ja. Ohne Versagung innerhalb von drei Monaten gilt sie als erteilt (§ 29 StFWG). Das Modell zählt ab der
Vorlage. -/
theorem frage_stmk_wahlordnung :
    StmkFwG.Funktionen.wahlordnungGiltAlsGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ false = some .ja := by decide +kernel

/-- **Frage:** Ich bin 2027 in Oberösterreich Abschnitts-Feuerwehrkommandant und 1961 geboren. Ist meine Funktion erloschen?
    **Antwort:** Ja. Die Funktion erlischt mit Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wird, also hier mit
Ablauf 2026 (§ 44 Oö. FWG 2015). -/
theorem frage_ooe_funktion_alter :
    OoeFwG.Funktionen.verbandsfunktionErloschenAlter 1961 2027 ⟨2027, 1, 1⟩ = some true := by decide +kernel

/-- **Frage:** Ich kündige in Oberösterreich meine Mitgliedschaft bei der Betriebsfeuerwehr. Die Erklärung langt am
1. März 2027 ein. Bin ich am selben Tag draußen?
    **Antwort:** Nein. Der Austritt wird vier Wochen nach dem Einlangen wirksam, also am 29. März 2027 (§ 30 Abs 10). -/
theorem frage_ooe_austritt :
    OoeFwG.Funktionen.austrittWirksamAm ⟨2027, 3, 1⟩ = some ⟨2027, 3, 29⟩ := by decide +kernel

/-- **Frage:** Ich bin in Kärnten 1961 geboren und möchte nach 65 in der Reserve bleiben. Kann ich das 2030?
    **Antwort:** Ja, mit meiner Zustimmung bis zum Ablauf des Jahres des 70. Lebensjahres, hier 2031 (§ 9 Abs 1
K-FWG 2021). -/
theorem frage_ktn_reserve :
    KtnFwG.Funktionen.reserveBisSiebzig true 1961 2030 ⟨2030, 1, 1⟩ = some true := by decide +kernel

/-- **Frage:** Ich war fünf Jahre Kommandant einer Kärntner Feuerwehr, aber nie einen ganzen Wahlabschnitt. Erfülle ich
die zusätzliche Voraussetzung für den Bezirksfeuerwehrkommandanten?
    **Antwort:** Nein. Verlangt ist ein ganzer Wahlabschnitt oder mindestens sechs Jahre (§ 62 Abs 2). -/
theorem frage_ktn_bezirk :
    KtnFwG.Funktionen.bezirkOderLandZusatz false 5 ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-- **Frage:** In unserer Vorarlberger Gemeinde kann keine Ortsfeuerwehr aufgestellt werden. Reichen drei Übungen im
Jahr?
    **Antwort:** Nein. § 15 Abs 2 Feuerpolizeiordnung verlangt wenigstens vier. -/
theorem frage_vbg_uebungen :
    VbgFwG.Funktionen.uebungenGenuegen false 3 ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-- **Frage:** Beim Brand ist in Vorarlberg der örtliche Kommandant noch nicht da, aber eine Nachbarfeuerwehr. Leitet
deren Kommandant die Löscharbeiten?
    **Antwort:** Ja, bis zum Eintreffen des örtlichen Kommandanten, wenn keine Sonderregelung besteht (§ 24 Abs 1). -/
theorem frage_vbg_leitung :
    VbgFwG.Funktionen.technischeLeitung false false true ⟨2026, 1, 1⟩ = some .ersterEingetroffener := by
  decide +kernel

end AustrianLawLean.Fragen.FeuerwehrFunktionen
