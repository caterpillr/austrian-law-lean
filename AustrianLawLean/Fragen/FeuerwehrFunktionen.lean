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

/-- **Frage:** Ich bin in Niederösterreich Feuerwehrkommandant und zugleich Unterabschnittsfeuerwehrkommandant. Darf deshalb
ein zweiter Stellvertreter nachgewählt werden?
    **Antwort:** Nein, deshalb nicht. Das Gesetz zählt die Ämter auf, die eine Nachwahl erlauben. Das Amt im Unterabschnitt
gehört nicht dazu. -/
theorem frage_noe_unterabschnitt :
    NOeFwG.Funktionen.zweiterStellvertreterWaehlbar (some .unterabschnittskommandant) none ⟨2027, 1, 1⟩ = some false := by decide +kernel

/-- **Frage:** Ich bin in Niederösterreich fachkundiger Laienrichter für die Feuerwehr, die volle Tagesgebühr beträgt
26,40 €. Bekomme ich 40 € Aufwandsentschädigung?
    **Antwort:** Ja. Sie beträgt 150 % der Tagesgebühr, also 39,60 €. Dieser Betrag wird auf volle Euro aufgerundet. -/
theorem frage_noe_laienrichter : NOeFwG.Funktionen.aufwandsentschaedigung 2640 ⟨2027, 1, 1⟩ = some 4000 := by decide +kernel

/-- **Frage:** In unserer steirischen Betriebsfeuerwehr, die der Bürgermeister vorgeschrieben hat, sind nur 40 % der
Mitglieder im Betrieb beschäftigt. Ist das zulässig?
    **Antwort:** Offen. Das hängt davon ab, was in Ihrem Verpflichtungsbescheid steht. Grundsätzlich gilt eine Untergrenze
von 50 %. In begründeten Ausnahmefällen darf der Bescheid bis auf 30 % heruntergehen. -/
theorem frage_stmk_quote :
    StmkFwG.Funktionen.quoteErfuellt true 40 100 none ⟨2027, 1, 1⟩ = some .offen := by decide +kernel

/-- **Frage:** Die steirische Landesregierung hat unsere Wahlordnung am 15. Jänner 2026 bekommen und nichts gesagt. Gilt sie
am 16. April 2026 als genehmigt?
    **Antwort:** Ja. Lehnt die Landesregierung sie nicht innerhalb von drei Monaten ab, gilt sie als genehmigt. Die drei
Monate zählen ab der Vorlage. -/
theorem frage_stmk_wahlordnung :
    StmkFwG.Funktionen.wahlordnungGiltAlsGenehmigt ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ false = some .ja := by decide +kernel

/-- **Frage:** Ich bin 1961 geboren und 2027 in Oberösterreich Abschnitts-Feuerwehrkommandant. Ist meine Funktion erloschen?
    **Antwort:** Ja. Sie erlischt mit Ablauf des Jahres, in dem Sie 65 werden. Bei Ihnen ist das Ende 2026. -/
theorem frage_ooe_funktion_alter :
    OoeFwG.Funktionen.verbandsfunktionErloschenAlter 1961 2027 ⟨2027, 1, 1⟩ = some true := by decide +kernel

/-- **Frage:** Ich bin in Oberösterreich bei einer Betriebsfeuerwehr und meine Austrittserklärung langt am 1. März 2027 ein.
Bin ich noch am selben Tag draußen?
    **Antwort:** Nein. Der Austritt wird vier Wochen nach dem Einlangen wirksam, also am 29. März 2027. Endet Ihr
Dienstverhältnis im Betrieb, gilt das auch als Austritt, außer Sie gehen in den Ruhestand. -/
theorem frage_ooe_austritt_bfw :
    OoeFwG.Funktionen.austrittWirksamAm ⟨2027, 3, 1⟩ = some ⟨2027, 3, 29⟩ := by decide +kernel

/-- **Frage:** Ich bin in Kärnten 1961 geboren. Kann ich 2030 noch in der Feuerwehr-Reserve sein?
    **Antwort:** Ja, wenn Sie zustimmen. Die Reserve dauert bis Ende des Jahres, in dem Sie 70 werden. Bei Ihnen ist das
Ende 2031. -/
theorem frage_ktn_reserve :
    KtnFwG.Funktionen.reserveBisSiebzig true 1961 2030 ⟨2030, 1, 1⟩ = some true := by decide +kernel

/-- **Frage:** Ich war fünf Jahre Kommandant einer Kärntner Feuerwehr, aber nie einen ganzen Wahlabschnitt. Kann ich
Bezirksfeuerwehrkommandant werden?
    **Antwort:** Nein, dafür reicht das nicht. Sie müssen einen ganzen Wahlabschnitt oder mindestens sechs Jahre Kommandant
gewesen sein. -/
theorem frage_ktn_bezirk_fwg :
    KtnFwG.Funktionen.bezirkOderLandZusatz false 5 ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-- **Frage:** In unserer Vorarlberger Gemeinde kann keine Ortsfeuerwehr aufgestellt werden. Reichen drei Übungen im Jahr?
    **Antwort:** Nein. Die Dienstpflichtigen müssen dann mindestens viermal im Jahr üben. -/
theorem frage_vbg_uebungen :
    VbgFwG.Funktionen.uebungenGenuegen false 3 ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-- **Frage:** In Vorarlberg brennt es, unser Kommandant ist noch nicht da, aber eine Nachbarfeuerwehr. Leitet ihr Kommandant
die Löscharbeiten?
    **Antwort:** Ja, bis unser Kommandant eintrifft. Das gilt, wenn es keine Sonderregelung gibt. -/
theorem frage_vbg_leitung :
    VbgFwG.Funktionen.technischeLeitung false false true ⟨2026, 1, 1⟩ = some .ersterEingetroffener := by
  decide +kernel

end AustrianLawLean.Fragen.FeuerwehrFunktionen
