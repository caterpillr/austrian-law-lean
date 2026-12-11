import AustrianLawLean.GSchG.Berufung
import AustrianLawLean.GSchG.Listen

/-!
# Fall: Der Brief aus dem Gemeindeamt (fiktiv)

## Sachverhalt

Eine niederösterreichische Gemeinde hat 3 400 Personen in der Wählerevidenz. Im Frühjahr 2026 lost der Bürgermeister nach § 5
Abs 1 GSchG die Personen aus, die in den Jahren 2027 und 2028 als Geschworene oder Schöffen tätig sein sollen, und legt das
Verzeichnis vom 1. bis 8. Juni 2026 im Gemeindeamt auf. Unter den Ausgelosten sind:

* eine Pflegerin, geboren am 12. April 1990, Staatsbürgerin mit Hauptwohnsitz in der Gemeinde, ohne Verurteilung und
  Strafverfahren, die ihren Sohn (geboren am 3. Februar 2017) allein erzieht und niemanden hat, der ihn an Verhandlungstagen
  betreuen kann. Sie stellt am 5. Juni 2026 im Gemeindeamt einen Befreiungsantrag;
* ein Bankangestellter, geboren am 2. Jänner 1962, Staatsbürger mit Hauptwohnsitz in der Gemeinde, ohne Verurteilung und
  Strafverfahren, der meint, er sei mit 65 zu alt, und am 9. Juni 2026 Einspruch erhebt;
* eine Richterin des Bezirksgerichts, die in der Gemeinde wohnt.

Der Bürgermeister legt das Verzeichnis am 28. September 2026 der Bezirkshauptmannschaft vor. Eine Beschwerde an das
Landesverwaltungsgericht entscheidet dieses bis zum Ende der Frist des § 10 Abs 2. Im Dezember bildet der Präsident des
Landesgerichts die Dienstlisten. Der Bankangestellte kommt auf die Hauptdienstliste der Schöffen; die Ladung zu einer am
Montag, 11. Jänner 2027 beginnenden Hauptverhandlung wird ihm am 23. Dezember 2026 zugestellt. Die Verhandlung ist auf drei Tage
angesetzt und dauert sieben.

Wie viele Personen lost die Gemeinde aus? Wer ist zu berufen, wer zu befreien? Waren Antrag und Einspruch rechtzeitig? Bis wann
muss das Verwaltungsgericht entscheiden? Und muss der Bankangestellte sieben Tage bleiben?

## Was der Fall zeigt

* **17 Ausgeloste (`fall_auslosung`):** fünf von tausend, 3 400 · 5 / 1 000 = 17 (§ 5 Abs 1). Die Auflage vom 1. bis 8. Juni
  dauert die acht Tage des § 5 Abs 3; der Befreiungsantrag am 5. Juni ist rechtzeitig, der Einspruch am 9. Juni nicht mehr
  (§ 5 Abs 4: „innerhalb der Auflegungsfrist“). Die Vorlage am 28. September ist rechtzeitig (§ 6).
* **Die Pflegerin wird befreit (`fall_pflegerin`):** Sie erfüllt die persönlichen Voraussetzungen (Annahme: die Wertungen des
  § 2 Z 1 und 2 sind `nein`), ist aber als allein erziehende Mutter eines Sohnes, der am 1. Jänner 2027 neun Jahre alt und bis
  zum Ende der zwei Jahre unmündig ist, ohne Unterstützung im Modell auf Antrag zu befreien (§ 4 Z 2 nach den Materialien, die
  VwGH 99/10/0048 wiedergibt, Anwendung; Annahmen: Unterstützung `nein`, in vorangegangenen Jahreslisten nicht gedient, keine
  Gefährdung öffentlicher Interessen).
* **Der Bankangestellte ist nicht zu alt (`fall_bankangestellter`):** Am 1. Jänner 2027 ist er 64; die Grenze von 65 Jahren gilt
  nur zu Beginn des ersten Jahres (§ 1 Abs 2). Ende 2028 ist er 66. Sein Einspruch wäre ohnehin verspätet gewesen.
* **Die Richterin wird ausgelost, aber nicht berufen (`fall_richterin`):** § 5 Abs 1 Satz 4 sortiert bei der Auslosung nur nach
  § 1 Abs 2 und dem Hauptwohnsitz aus; § 3 Z 5 schließt sie aus.
* **Das Verwaltungsgericht muss bis Freitag, 13. November 2026 entscheiden (`fall_frist`):** Der 15. November 2026 ist ein
  Sonntag (§ 10 Abs 2).
* **Sieben Tage, obwohl nur fünf (`fall_verhandlung`):** Die Ladung am 23. Dezember für den 11. Jänner war rechtzeitig im Sinn
  des § 14 Abs 2 (mindestens 14 Tage, eine Sollvorschrift). Die Heranziehung zu drei Tagen ist zulässig; die Verhandlung dauert
  sieben, und er muss bis zur Urteilsfällung bleiben (§ 14 Abs 3 Satz 2, `GSchG.Listen.mussFortsetzen`). Die Dienstliste ist die des ersten Viertels 2027, in
  dem die Hauptverhandlung beginnt (OGH RS0122934).

## Verwendete Normen

§§ 1 bis 6, 10, 13, 14 Geschworenen- und Schöffengesetz 1990; § 21 Abs 2 ABGB; § 6 TilgG (über `GSchG.Berufung`); VwGH
99/10/0048; OGH 15 Os 95/07w (RS0122934).

## Nicht modelliert

Die Wertungen des § 2 Z 1 und 2 (hier als `nein` angenommen), das Verfahren der Bezirkshauptmannschaft und des Gerichts (§§ 7
bis 9, 12, 13 Abs 2 bis 6), die Reihenfolge in der Dienstliste und die Gebühren der Geschworenen und Schöffen (§ 17).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Schoeffenbrief

open AustrianLawLean.GSchG
open AustrianLawLean.AVG.Fristen (tagNr)

/-- Die Pflegerin (Wertungen des § 2 Z 1 und 2 als `nein` angenommen). -/
def pflegerin : Berufung.Person :=
  { geburt := ⟨1990, 4, 12⟩, staatsbuerger := true, hauptwohnsitzInland := true, stellungen := [],
    unbeschraenkteVerurteilung := false, strafverfahren := [], zustandHindert := .nein, spracheHindert := .nein }

/-- Der Bankangestellte (Wertungen des § 2 Z 1 und 2 als `nein` angenommen). -/
def bankangestellter : Berufung.Person :=
  { pflegerin with geburt := ⟨1962, 1, 2⟩ }

/-- Auslosung, Auflage, Antrag, Einspruch und Vorlage (§§ 5, 6). -/
theorem fall_auslosung :
    Listen.auszulosen false 3400 = 17 ∧
    Listen.auflageGenuegt (tagNr 2026 6 1) (tagNr 2026 6 8) = true ∧
    Listen.einspruchRechtzeitig (tagNr 2026 6 1) (tagNr 2026 6 8) (tagNr 2026 6 5) = true ∧
    Listen.einspruchRechtzeitig (tagNr 2026 6 1) (tagNr 2026 6 8) (tagNr 2026 6 9) = false ∧
    Listen.vorlageRechtzeitig 2026 ⟨2026, 9, 28⟩ = true := by
  decide

/-- Die Pflegerin ist berufbar, aber auf Antrag zu befreien. -/
theorem fall_pflegerin :
    Berufung.ergebnis pflegerin 2027 = .berufbar ∧
    Berufung.befreiung (Berufung.beispielLage [.alleinerziehend ⟨2017, 2, 3⟩ .nein]) = .befreit := by
  decide

/-- Der Bankangestellte ist berufbar; am 1. Jänner 2027 ist er 64, am 31. Dezember 2028 66 Jahre alt. -/
theorem fall_bankangestellter :
    Berufung.ergebnis bankangestellter 2027 = .berufbar ∧
    Grundlagen.Datum.lebensalter ⟨1962, 1, 2⟩ ⟨2027, 1, 1⟩ = 64 ∧
    Grundlagen.Datum.lebensalter ⟨1962, 1, 2⟩ ⟨2028, 12, 31⟩ = 66 := by
  decide

/-- Die Richterin wird ausgelost, ist aber nach § 3 Z 5 nicht zu berufen. -/
theorem fall_richterin :
    Berufung.inAuslosung Berufung.beispielRichterin 2027 = true ∧ Berufung.ergebnis Berufung.beispielRichterin 2027 = .nichtBerufbar :=
  ⟨Berufung.auslosung_nicht_hinreichend.1, Berufung.auslosung_nicht_hinreichend.2.1⟩

/-- Das Verwaltungsgericht entscheidet bis Freitag, 13. November 2026. -/
theorem fall_frist : Listen.entscheidungsfristEnde 2026 = ⟨2026, 11, 13⟩ := by decide

/-- Ladung rechtzeitig, Heranziehung zu drei Tagen zulässig, sieben Diensttage, Dienstliste des ersten Viertels 2027. -/
theorem fall_verhandlung :
    Listen.ladungTunlichstRechtzeitig (tagNr 2026 12 23) (tagNr 2027 1 11) = true ∧
    Listen.heranziehungZulaessig false [⟨3, 7⟩] = true ∧ Listen.diensttage [⟨3, 7⟩] = 7 ∧
    Listen.mussFortsetzen true false false 7 = true ∧
    Listen.massgeblicheDienstliste ⟨2026, 12, 23⟩ ⟨2027, 1, 11⟩ = (2027, 1) := by
  decide

end AustrianLawLean.Faelle.Schoeffenbrief
