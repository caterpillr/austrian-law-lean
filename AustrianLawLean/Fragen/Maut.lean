import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.BStMG.Mautprellerei

/-!
# Fragen: Maut und Vignette

Beispielfragen an die Module von AP 80. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Maut

/-! ## Vignette oder fahrleistungsabhängige Maut -/

open BStMG.Vignette in
/-- **Frage:** Ich fahre mit meinem Kastenwagen (technisch zulässige Gesamtmasse 3 500 kg) auf der
    Autobahn. Brauche ich eine Vignette oder die fahrleistungsabhängige Maut?
    **Antwort:** Ja, die Vignette genügt, denn die fahrleistungsabhängige Maut gilt erst für mehrspurige
    Fahrzeuge über 3,5 Tonnen (§ 6, § 10 Abs 1 BStMG); mit 3 501 kg wäre es schon die
    fahrleistungsabhängige Maut. -/
theorem frage_kastenwagen_3500 :
    mautart { spur := .mehrspurig, gesamtmasseKg := 3500 } = .zeitabhaengig ∧
    mautart { spur := .mehrspurig, gesamtmasseKg := 3501 } = .fahrleistungsabhaengig := by
  decide

/-! ## Gültigkeit der Zweimonatsvignette -/

open BStMG.Vignette AVG.Fristen in
/-- **Frage:** Meine digitale Zweimonatsvignette gilt ab 1. Oktober 2026. Darf ich am 3. Dezember 2026
    noch auf der Autobahn fahren?
    **Antwort:** Nein, die Gültigkeit endet mit Ablauf des 1. Dezember 2026 (Tag mit demselben
    Tagesdatum zwei Monate später, § 11 Abs 1 BStMG); am 1. Dezember wäre es noch gegangen. -/
theorem frage_zweimonatsvignette_abgelaufen :
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 3) = false ∧
    ({ typ := .zweimonats, erster := ⟨2026, 10, 1⟩ } : Vignette).gueltigAm (tagNr 2026 12 1) = true := by
  decide

open BStMG.Vignette AVG.Fristen in
/-- **Frage:** Ich will eine digitale Zweimonatsvignette über den Jahreswechsel. Berechtigt sie an weniger
    Kalendertagen, wenn ihr erster Gültigkeitstag der 31. Dezember 2026 ist statt der 28. Dezember 2026?
    **Antwort:** Ja, an drei Tagen weniger, obwohl beide am selben Tag enden. Beide enden mit Ablauf des 28. Februar 2027: ab 28. Dezember nach § 11 Abs 1 Satz 3 BStMG (Tag mit
    demselben Tagesdatum), ab 31. Dezember nach Satz 4 (den 31. gibt es im Februar nicht, also der Monatsletzte). Ab
    28. Dezember berechtigt sie an 63 Kalendertagen, ab 31. Dezember nur an 60 (beide Tage mitgezählt; angenommen ist,
    dass die Vignette am ersten Gültigkeitstag schon ganz gilt). -/
theorem frage_zweimonatsvignette_jahreswechsel :
    ({ typ := .zweimonats, erster := ⟨2026, 12, 28⟩ } : Vignette).letzterTag = tagNr 2027 2 28 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).letzterTag = tagNr 2027 2 28 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 28⟩ } : Vignette).tage = 63 ∧
    ({ typ := .zweimonats, erster := ⟨2026, 12, 31⟩ } : Vignette).tage = 60 := by
  decide

open BStMG.Vignette AVG.Fristen in
/-- **Frage:** Berechtigt eine Zweimonatsvignette immer an mindestens 60 Tagen?
    **Antwort:** Ja, für jeden ersten Gültigkeitstag ab dem Jahr 2000 (ein gültiges Datum) im Modell an 60 bis 63
    Kalendertagen, der erste und der letzte Tag mitgezählt: zwei Monate nach § 11 Abs 1 Satz 2 bis 4 BStMG sind 59 bis 62
    Tage, dazu kommt der erste Tag (angenommen ist, dass die Vignette am ersten Gültigkeitstag schon ganz gilt; wann
    eine gekaufte digitale Vignette wirksam wird, ist nicht modelliert). 60 Tage sind es etwa ab 31. Dezember 2026, 63
    ab 1. Juli 2027. -/
theorem frage_zweimonatsvignette_mindestens_60_tage (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    60 ≤ ({ typ := .zweimonats, erster := d } : Vignette).tage ∧
    ({ typ := .zweimonats, erster := d } : Vignette).tage ≤ 63 :=
  tage_zweimonats d hd h2000

open BStMG.Vignette in
/-- **Frage:** Berechtigt die Jahresvignette 2028 an mehr Tagen als die Jahresvignette 2027?
    **Antwort:** Ja, an einem Tag mehr: Jede Jahresvignette berechtigt vom 1. Dezember des Vorjahres bis 31. Jänner des
    Folgejahres (§ 11 Abs 1 Satz 1 BStMG), die für 2027 an 427 Tagen, die für 2028 an 428, weil 2028 ein Schaltjahr ist
    (29. Februar 2028). Allgemein: 427 Tage, im Schaltjahr 428 (`tage_jahresvignette`, im Modell für Kalenderjahre ab
    2001; der 1. Dezember des Vorjahres zählt als ganzer Tag). -/
theorem frage_jahresvignette_schaltjahr :
    (jahresvignette 2027).tage = 427 ∧ (jahresvignette 2028).tage = 428 := by
  decide

/-! ## Klebevignette 2027 -/

open BStMG.Vignette in
/-- **Frage:** Kann ich die Jahresvignette 2027, die schon ab 1. Dezember 2026 gilt, noch als
    Klebevignette kaufen?
    **Antwort:** Nein, Vignetten, die ab dem 1. Dezember 2026 zur Benützung berechtigen, gibt es nur noch
    als digitale Vignette (§ 11 Abs 2 BStMG); das gilt in beiden Lesarten der Formel „ab dem 1. Dezember 2026“.
    Offen ist die Jahresvignette 2026: Nach der Mautordnung (Punkt 1.5.1) gilt die Klebevignette 2026 bis
    31. Jänner 2027, dem Wortlaut nach könnte schon sie unter die Formel fallen (Wertung, `BStMG/Vignette`). -/
theorem frage_klebevignette_2027 :
    ((jahresvignette 2027).klebevignetteZulaessig .beginn = false ∧
      (jahresvignette 2027).klebevignetteZulaessig .wortlaut = false) ∧
    ((jahresvignette 2026).klebevignetteZulaessig .beginn = true ∧
      (jahresvignette 2026).klebevignetteZulaessig .wortlaut = false) := by
  decide

/-! ## Ersatzmaut und Strafe -/

open BStMG.Mautprellerei in
/-- **Frage:** Ich habe per Post eine Aufforderung zur Zahlung einer Ersatzmaut bekommen (Ausfertigung am
    Tag 100), die Zahlung wurde aber erst am Tag 129, einen Tag nach Ablauf der vier Wochen, dem Konto
    gutgeschrieben. Bin ich noch straflos?
    **Antwort:** Nein, die Ersatzmaut muss binnen vier Wochen ab Ausfertigung gutgeschrieben werden
    (§ 19 Abs 4 BStMG); verspätet bleibt die Tat strafbar (300 bis 3 000 Euro, § 20 Abs 1). Am letzten
    Tag der Frist (Tag 128) wäre die Zahlung noch rechtzeitig gewesen. -/
theorem frage_ersatzmaut_einen_tag_zu_spaet :
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  zahlung := some 129 } 130 = .strafbar ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  zahlung := some 128 } 130 = .straflosDurchErsatzmaut := by
  decide

open BStMG.Mautprellerei in
/-- **Frage:** Ich habe nie eine Aufforderung zur Ersatzmaut erhalten (nicht wirksam zugestellt), jetzt
    läuft das Strafverfahren. Kann ich die Ersatzmaut noch zahlen?
    **Antwort:** Ja, nach der Rechtsprechung des Verwaltungsgerichtshofs wird die Zahlungsfrist erst mit
    wirksamer Aufforderung in Gang gesetzt, die Ersatzmaut kann noch im Strafverfahren gezahlt werden und
    macht die Tat straflos (§ 20 Abs 5 BStMG); nicht mehr, wenn das Verfahren schon beendet ist. -/
theorem frage_ersatzmaut_im_strafverfahren :
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  wirksam := false } 300 = .nochZahlbarImVerfahren ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  wirksam := false, zahlung := some 300 } 300 = .straflosDurchErsatzmaut ∧
    beurteilung { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
                  wirksam := false, verfahrensende := some 250 } 300 = .strafbar := by
  decide

/-! ## Haftung des Zulassungsbesitzers -/

open BStMG.Mautprellerei in
/-- **Frage:** Mein Sohn ist mit meinem Auto ohne Vignette gefahren und wurde bestraft. Muss ich als
    Zulassungsbesitzer die Strafe zahlen?
    **Antwort:** Nein, die Haftung des Zulassungsbesitzers für Geldstrafe und Verfahrenskosten gilt nur für
    Übertretungen der fahrleistungsabhängigen Maut (§ 23 Abs 1 BStMG, Verweis auf § 20 Abs 2), nicht für
    die Vignette (§ 20 Abs 1); bei einem Lkw über 3,5 Tonnen, den ich überlassen habe, wäre es anders. -/
theorem frage_zulassungsbesitzer_haftung :
    zulassungsbesitzerHaftet .abs1 true = false ∧ zulassungsbesitzerHaftet .abs2 true = true := by
  decide

end AustrianLawLean.Fragen.Maut
