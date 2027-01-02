import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Volksanwaltschaft, Zuständigkeit: Beschwerde und Antwortfrist (§§ 2, 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer `20000020`, Stand 2. Jänner 2027.
Dokumentnummern: § 1 `LNO40000133` (1981, unverändert), § 2 `LNO40078481` (ab 1. September 2025), § 3 `LNO40000135` (1981, unverändert).
Der Vermerk in § 4 Abs 2 regelt das Inkrafttreten von § 2 Abs 4 in der Fassung LGBl. Nr. 63/2025; der Vergleich mit der Vorfassung
`LNO40000134` (1. Jänner 1981 bis 31. August 2025) zeigt Abs 1 bis 3 gleich.

## Geltungsbeginn

Gelesen: § 4 Abs 1 (Inkrafttreten 1. Jänner 1981). § 4 Abs 2 (Abs 4 des § 2 ab 1. September 2025) ist nicht gerechnet. Die Funktionen sagen für Vorgänge
vor dem 1. Jänner 1981 `offen`.

Hinweis zum Verweis: § 1 erklärt die Volksanwaltschaft „gemäß § 9 Abs. 1 dieses Bundesgesetzes“ für zuständig, das Bundesgesetz BGBl. Nr. 121/1977.
Dessen Wortlaut ist nicht gelesen und nicht modelliert; ob dieser Verweis heute noch auf das geltende Bundesgesetz zielt, ist nicht geprüft.

Lesarten:
* „sofern er von diesen Mißständen betroffen ist“ und „soweit ihm ein Rechtsmittel nicht oder nicht mehr zur Verfügung steht“ (§ 2 Abs 1):
  beide Bedingungen sind notwendig. Fehlt eine, ist die Beschwerde wegen dieses Mißstandes `nein`. Das „soweit“ heißt: die Beschwerde ist nur für den
  Teil zulässig, für den kein Rechtsmittel (mehr) besteht.
* Ob ein Mißstand in der Verwaltung des Landes liegt (einschließlich der Tätigkeit als Träger von Privatrechten), ist Eingabe. Gemeinden nennt der Text nicht.
* Acht Wochen (§ 3 Abs 1): Lesart, dass die Frist am Tag nach dem Zugang der Empfehlung beginnt, also 56 Tage nach dem Zugang rechnerisch endet.
  Ob das Ende verschoben wird, sagt der Text nicht: bis sieben Tage danach `offen`, später `nein` (Annahme des Verschiebungsfensters, wie in TirLRHG/Berichte). Liegt das rechnerische Ende zwischen dem
  22. März 2020 und dem 30. Juni 2021, bleibt eine spätere Antwort `offen` (COVID-Regeln nicht gelesen).

## Nicht modelliert

@nicht-modelliert p1/t1: Zuständigkeitserklärung für die Landesverwaltung; der Bereich ist Eingabe (`landesverwaltung`), die Zuständigkeit selbst wird nicht gerechnet.
@nicht-modelliert p2/abs1/satz2: Prüfpflicht für jede Beschwerde; keine Frist im Text.
@nicht-modelliert p2/abs1/satz3: Mitteilung des Ergebnisses an den Beschwerdeführer; kein Datum.
@nicht-modelliert p2/abs2: Prüfung von Amts wegen; eine Befugnis, keine Pflicht und kein Datum.
@nicht-modelliert p2/abs3: Unabhängigkeit der Volksanwaltschaft; keine Rechenregel.
@nicht-modelliert p2/abs4: Geheimhaltung in gleichem Umfang wie das ersuchte Organ; keine Rechenregel.
@nicht-modelliert p3/abs1/satz1: Befugnis, Empfehlungen zu erteilen; keine Frist.
@nicht-modelliert p3/abs2/satz1: Jahresbericht an den Landtag ohne festes Datum.
@nicht-modelliert p3/abs2/satz2: Äußerung der Landesregierung binnen acht Wochen; der Beginn dieser Frist steht nicht im Text, also ohne Eingabe nicht gerechnet.

Die Tags oben stehen, weil die Paragraphen beansprucht sind; die gerechneten Sätze stehen bei den Funktionen unten.
-/

namespace AustrianLawLean.NOeVAZ

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der geltenden Fassung (Inkrafttreten nach § 4 Abs 1): 1. Jänner 1981. -/
def fassungAb : Datum := ⟨1981, 1, 1⟩

/-- § 2 Abs 1 Satz 1: Beschwerde wegen behaupteter Mißstände in der Verwaltung des Landes Niederösterreich, wenn der Beschwerdeführer betroffen ist
und soweit ihm kein Rechtsmittel (mehr) zur Verfügung steht. `ja` für diesen Mißstand, sonst `nein`.
@key p2/abs1/satz1 -/
def beschwerdeZulaessig (landesverwaltung betroffen rechtsmittelZurVerfuegung : Bool) : Wertung :=
  if !landesverwaltung || !betroffen || rechtsmittelZurVerfuegung then .nein else .ja

/-- § 2 Abs 1 Satz 1 mit dem Beginn der Fassung: `offen` vor dem 1. Jänner 1981. -/
def beschwerdeZulaessigAm (stichtag : Datum) (landesverwaltung betroffen rechtsmittelZurVerfuegung : Bool) : Wertung :=
  if Datum.le fassungAb stichtag then beschwerdeZulaessig landesverwaltung betroffen rechtsmittelZurVerfuegung else .offen

/-- § 3 Abs 1: Ende der achtwöchigen Antwortfrist (Lesart: 56 Tage ab dem Tag nach dem Zugang der Empfehlung).
@key p3/abs1/satz2 -/
def antwortEnde (zugang : Datum) : Datum := Datum.plusTage zugang 56

/-- § 3 Abs 1: Antwort der Landesregierung rechtzeitig. `ja`, wenn sie bis zum rechnerischen Ende eingeht; bis sieben Tage danach `offen`;
später `nein`; `offen` vor dem 1. Jänner 1981 und im COVID-Zeitraum 2020 bis Mitte 2021 (nicht gelesen).
@key p3/abs1/satz2 -/
def antwortRechtzeitig (zugang eingang : Datum) : Wertung :=
  if Datum.le fassungAb zugang then
    if Datum.le eingang (antwortEnde zugang) then .ja
    else if Datum.le ⟨2020, 3, 22⟩ (antwortEnde zugang) && Datum.le (antwortEnde zugang) ⟨2021, 6, 30⟩
      || Datum.le eingang (Datum.plusTage (antwortEnde zugang) 7) then .offen
    else .nein
  else .offen

/-! ## Beispiele -/

theorem noeVAZ_beschwerde_grenzen :
    beschwerdeZulaessig true true false = .ja ∧
    beschwerdeZulaessig true true true = .nein ∧
    beschwerdeZulaessig true false false = .nein ∧
    beschwerdeZulaessig false true false = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem noeVAZ_beschwerde_vor_1981 :
    beschwerdeZulaessigAm ⟨1980, 12, 31⟩ true true false = .offen ∧
    beschwerdeZulaessigAm ⟨1981, 1, 1⟩ true true false = .ja :=
  ⟨rfl, rfl⟩

theorem noeVAZ_antwort_frist_beispiel :
    antwortEnde ⟨2024, 3, 1⟩ = ⟨2024, 4, 26⟩ ∧
    antwortRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 4, 26⟩ = .ja ∧
    antwortRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 4, 27⟩ = .offen := by
  decide +kernel

/-- Nach dem Verschiebungsfenster von sieben Tagen ist die Antwort verspätet. -/
theorem noeVAZ_antwort_nein_nach_fenster :
    antwortRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 4, 30⟩ = .offen ∧
    antwortRechtzeitig ⟨2024, 3, 1⟩ ⟨2024, 5, 10⟩ = .nein := by
  decide +kernel

theorem noeVAZ_antwort_vor_1981 :
    antwortRechtzeitig ⟨1980, 12, 1⟩ ⟨1980, 12, 2⟩ = .offen := by
  decide +kernel

end AustrianLawLean.NOeVAZ
