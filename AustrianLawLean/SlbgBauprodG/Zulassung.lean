import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Bauproduktegesetz: Dauer der Bautechnischen Zulassung (§ 8 Abs 4)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000919` (RIS, Landesrecht Salzburg). Fassung: `LSB40016503`, in Kraft seit 1. 1. 2015 (§ 20 Abs 1); in der
RIS-Liste der Gesamtfassung vom 2027-01-01 gibt es für § 8 keine spätere Fassung.

Wortlaut § 8 Abs 4 (Auszug, Fassung `LSB40016503`; Sätze nach Zählung des Absatzes):
* Satz 1: „Über den Antrag auf Erteilung einer Bautechnischen Zulassung ist mit Bescheid zu entscheiden.“
* Satz 4: „Die Bautechnische Zulassung ist auf höchstens fünf Jahre zu befristen.“
* Satz 5: „Eine Verlängerung um jeweils höchstens fünf Jahre ist zulässig, wenn der Antrag vor Ablauf der Frist eingebracht worden ist.“

Annahmen (Lesarten):
* Zählweise: fünf Kalenderjahre ab dem Tag des Beginns. Der letzte Tag, den die Befristung höchstens haben darf, ist der Tag vor
  dem gleichen Datum nach fünf Jahren. Der Text nennt keine Zählweise. Fällt das Ende auf den Tag danach, ist das Ergebnis `offen`
  (die Frist könnte auch mit diesem Tag enden). Für einen Beginn am 29. Februar fehlt das gleiche Datum fünf Jahre später:
  Ein Ende am 28. Februar oder 1. März dieses Jahres ist `offen`, ein früheres zulässig, ein späteres nicht.
* „vor Ablauf der Frist“: ein Antrag am letzten Tag der Frist zählt als rechtzeitig. Fällt dieser Tag auf einen Samstag,
  Sonntag, Feiertag, den Karfreitag oder den 24. Dezember, sagt der Text nicht, ob das Ende nach § 33 Abs 2 AVG auf den
  nächsten Werktag rückt: Ein Antrag bis zu diesem Werktag ist `offen`, ein späterer verspätet
  (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). `antrag` ist der Tag, den der Aufrufer angibt (Tag des
  Einlangens oder, wo der Postlauf nicht zählt, der Postaufgabe).
* Die Verlängerung beginnt am Tag nach dem Ablauf der bisherigen Frist (Lesart, der Text sagt nur „um jeweils höchstens fünf
  Jahre“).
* Eingaben, bei denen das Ende vor dem Stichtag liegt, sind unmöglich: `offen`.

## Rechtsprechung

Abfragen im RIS am 1. 1. 2027: Norm „Bauproduktegesetz“ mit Suchworten „Bautechnische Zulassung“ bei VwGH, LVwG und
Justiz: je 0 Treffer in den Rechtssätzen. Ein Rechtssatz zur Dauer der Befristung oder zur Verlängerung liegt nicht vor; die
Regeln oben folgen allein dem Wortlaut (und sind deshalb keine Rechtsprechungssätze).

## Befunde

* Eine Befristung über fünf Jahre hinaus ist nicht zulässig (`befristung_sieben_jahre_nein`). Die Grenze liegt beim Tag vor dem
  gleichen Datum nach fünf Jahren, das ist eine Zählweise (Annahme); einen Tag danach ist es `offen` (`befristung_grenze_beispiel`).
* Eine Verlängerung braucht den Antrag vor dem Ablauf; ein Antrag danach ist verspätet (`verlaengerung_verspaetet_nein`). Fällt
  der Ablauf auf einen freien Tag, bleibt der Antrag bis zum nächsten Werktag `offen` (`verlaengerung_wochenende_offen`,
  `verlaengerung_feiertag_offen`).

## Geltungsbeginn

Modelliert ist § 8 in der Fassung `LSB40016503`, in Kraft seit 1. 1. 2015 (§ 20 Abs 1). Für einen Stichtag vor diesem Tag
(Erteilung vor 2015) ist das Ergebnis `offen`. Für Zulassungen vor 2015 sagt § 20 nur, dass Österreichische Technische
Zulassungen und Übereinstimmungszeugnisse bis zum Ablauf ihrer Geltungsdauer gültig bleiben (§ 20 Abs 4); ob und wie lange eine
frühere Bautechnische Zulassung gilt, ist hier nicht geprüft.

## Nicht modelliert

* Die Voraussetzungen der Erteilung (§ 8 Abs 1 bis 3 und Abs 4 Sätze 1 und 2), die Vorschreibungen (§ 8 Abs 4 Satz 3), Inhalt
  (Abs 5), Wirkung gegenüber Dritten (Abs 6) und die jährliche Liste (Abs 7).
* Eine Zulassung aus einem anderen Bundesland nach der Länder-Vereinbarung gilt als gleichwertig (§ 8 Abs 7 Satz 2); dieses Modul
  gilt nur für Zulassungen dieses Gesetzes.
-/

namespace AustrianLawLean.SlbgBauprodG.Zulassung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 verlaengertAntrag endeAvgOderArt5)

/-- Höchstdauer einer Befristung (Satz 4) und jeder Verlängerung (Satz 5) in Jahren. -/
def hoechstdauerJahre : Nat := 5

/-- Beginn der Fassung von § 8 (§ 20 Abs 1: in Kraft seit 1. 1. 2015).
    @key 20000919/p20@LSB40029690/abs1/satz1
    @nicht-modelliert 20000919/p20@LSB40029690/abs1/satz2: Außerkrafttreten des alten Bauproduktegesetzes, ohne eigene Rechtsfolge -/
def fassungBeginn : AustrianLawLean.Grundlagen.Datum := ⟨2015, 1, 1⟩

/-- Der letzte Tag, den eine Befristung ab dem Stichtag `stichtag` (Tag der Erteilung) höchstens haben darf
    (Zählweise als Annahme: siehe Dateikopf). -/
def hoechstesEnde (stichtag : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.Grundlagen.Datum :=
  vortag (plusJahre stichtag hoechstdauerJahre)

/-- Befristung auf das Ende `ende` bei Erteilung am `stichtag`: `ja`, wenn das Ende nicht nach dem Höchstende liegt; `offen`
    bei einem Tag danach (Zählweise), vor dem 1. 1. 2015 und bei einem Ende vor dem Stichtag (unmögliche Eingabe); sonst
    `nein`. Beginnt die Frist an einem 29. Februar, sind nur der 28. Februar und der 1. März fünf Jahre später `offen`.
    @key 20000919/p8@LSB40016503/abs4/satz4
    @nicht-modelliert 20000919/p8@LSB40016503/abs1: Antragsrecht der Hersteller und die fünf Fälle (Z 1 bis 5), in denen eine Zulassung beantragt werden kann
    @nicht-modelliert 20000919/p8@LSB40016503/abs2: Unterlagen zum Antrag, Probestücke auf Aufforderung, Auswahl der Sachverständigen
    @nicht-modelliert 20000919/p8@LSB40016503/abs3: Zurückweisung, wenn die Zulassungsstelle feststellt, dass kein Anlass besteht
    @nicht-modelliert 20000919/p8@LSB40016503/abs4/satz1: Entscheidung mit Bescheid, ohne Frist
    @nicht-modelliert 20000919/p8@LSB40016503/abs4/satz2: Erteilung bei Vorliegen der Voraussetzungen, Tatfrage
    @nicht-modelliert 20000919/p8@LSB40016503/abs4/satz3: Vorschreibungen zum Einbau und zur Anwendung
    @nicht-modelliert 20000919/p8@LSB40016503/abs5: Mindestinhalt der Zulassung
    @nicht-modelliert 20000919/p8@LSB40016503/abs6: kein Eingriff in Rechte Dritter
    @nicht-modelliert 20000919/p8@LSB40016503/abs7: jährliche Liste der Zulassungsstelle und Gleichwertigkeit von Zulassungen anderer Länder -/
def befristungZulaessig (stichtag ende : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if stichtag.lt fassungBeginn = true then .offen
  else if ende.lt stichtag = true then .offen
  else if stichtag.monat = 2 ∧ stichtag.tag = 29 then
    if le ende ⟨stichtag.jahr + hoechstdauerJahre, 2, 27⟩ then .ja
    else if le ende ⟨stichtag.jahr + hoechstdauerJahre, 3, 1⟩ then .offen
    else .nein
  else if le ende (hoechstesEnde stichtag) then .ja
  else if le ende (folgetag (hoechstesEnde stichtag)) then .offen
  else .nein

/-- Verlängerung: der Antrag (`antrag`) wird vor dem Ablauf der bisherigen Frist (letzter Tag `ablauf`) eingebracht.
    `ja` bis zum Ablauf; fällt dieser auf einen freien Tag, `offen` bis zum nächsten Werktag; danach `nein`. Für einen Ablauf
    vor dem 1. 1. 2015 `offen`. Lief die Frist (höchstens fünf Jahre vor dem Ablauf beginnend) im Frühjahr 2020, ist ein
    sonst verspäteter Antrag bis zum verlängerten Ende `offen` (COVID-19-VwBG, **Lesart**: wie ein verfahrenseinleitender
    Antrag).
    @key 20000919/p8@LSB40016503/abs4/satz5 -/
def verlaengerungAntragRechtzeitig (ablauf antrag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if ablauf.lt fassungBeginn = true then .offen
  else
    let beginn : AustrianLawLean.Grundlagen.Datum := ⟨ablauf.jahr - hoechstdauerJahre, ablauf.monat, ablauf.tag⟩
    offenBis (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ablauf antrag) (beruehrt2020 beginn ablauf)
      (endeAvgOderArt5 (verlaengertAntrag beginn ablauf)) antrag

/-- Eine Verlängerung nach Ablauf `ablauf`, beantragt am `antrag`, bis zum Ende `neuesEnde`: die Verlängerung beginnt am
    Tag nach dem Ablauf (Lesart) und darf höchstens fünf Jahre dauern. Ein verspäteter Antrag oder eine zu lange Dauer ergeben
    `nein`, auch wenn das jeweils andere offen ist. -/
def verlaengerungZulaessig (ablauf antrag neuesEnde : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  match verlaengerungAntragRechtzeitig ablauf antrag, befristungZulaessig (folgetag ablauf) neuesEnde with
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, dauer => dauer
  | .offen, _ => .offen

/-! ## Sätze und Beispiele -/

/-- Beispiel: Beginnt die Zulassung am 1. 1. 2027, ist das Höchstende der 31. 12. 2031. -/
theorem hoechstesEnde_beispiel : hoechstesEnde ⟨2027, 1, 1⟩ = ⟨2031, 12, 31⟩ := by
  decide

/-- Beispiel: Eine Zulassung vom 1. 1. 2027 bis 31. 12. 2031 ist zulässig; bis 1. 1. 2032 ist es ungeklärt (Zählweise), nicht
    „nein“. -/
theorem befristung_grenze_beispiel :
    befristungZulaessig ⟨2027, 1, 1⟩ ⟨2031, 12, 31⟩ = .ja ∧ befristungZulaessig ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = .offen := by
  decide

/-- Beispiel: Eine Befristung auf sieben Jahre ist nicht zulässig (auch mit dem Tag danach nicht, nach der Zählweise). -/
theorem befristung_sieben_jahre_nein :
    befristungZulaessig ⟨2027, 1, 1⟩ ⟨2033, 12, 31⟩ = .nein := by
  decide

/-- Beispiel: Bei einem Beginn am 29. Februar 2028 sind nur der 28. Februar und der 1. März 2033 `offen` (die Zählweise für
    den fehlenden Jahrestag ist nicht geregelt). -/
theorem befristung_schaltjahr_offen :
    befristungZulaessig ⟨2028, 2, 29⟩ ⟨2033, 2, 27⟩ = .ja ∧ befristungZulaessig ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = .offen ∧
    befristungZulaessig ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ = .offen ∧ befristungZulaessig ⟨2028, 2, 29⟩ ⟨2033, 3, 2⟩ = .nein := by
  decide

/-- Beispiel: Eine Erteilung vor dem 1. 1. 2015 ist `offen`, auch wenn die Dauer über fünf Jahre nicht hinausginge. -/
theorem befristung_vor_2015_offen : befristungZulaessig ⟨2014, 6, 1⟩ ⟨2019, 5, 31⟩ = .offen := by
  decide

/-- Beispiel: Ein Ende vor dem Stichtag ist eine unmögliche Eingabe und gibt `offen`, nicht `ja`. -/
theorem befristung_ende_vor_stichtag_offen : befristungZulaessig ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = .offen := by
  decide

/-- Beispiel: Ein Antrag am Ablauf (31. 12. 2031, ein Mittwoch) ist rechtzeitig, einer am 1. 1. 2032 nicht. -/
theorem verlaengerung_antrag_grenze :
    verlaengerungAntragRechtzeitig ⟨2031, 12, 31⟩ ⟨2031, 12, 31⟩ = .ja ∧
    verlaengerungAntragRechtzeitig ⟨2031, 12, 31⟩ ⟨2032, 1, 1⟩ = .nein := by
  decide +kernel

/-- Beispiel: Fällt der Ablauf auf einen Samstag (31. 12. 2033), ist ein Antrag am Montag, 2. 1. 2034, `offen`, einer am
    3. 1. 2034 verspätet. -/
theorem verlaengerung_wochenende_offen :
    verlaengerungAntragRechtzeitig ⟨2033, 12, 31⟩ ⟨2034, 1, 2⟩ = .offen ∧
    verlaengerungAntragRechtzeitig ⟨2033, 12, 31⟩ ⟨2034, 1, 3⟩ = .nein := by
  decide +kernel

/-- Beispiel: Läuft die Frist am 24. 12. 2031 ab, ist ein Antrag am Montag, 29. 12., `offen`, einer am 30. 12. verspätet. -/
theorem verlaengerung_feiertag_offen :
    verlaengerungAntragRechtzeitig ⟨2031, 12, 24⟩ ⟨2031, 12, 29⟩ = .offen ∧
    verlaengerungAntragRechtzeitig ⟨2031, 12, 24⟩ ⟨2031, 12, 30⟩ = .nein := by
  decide +kernel

/-- Beispiel: Eine zu lange Verlängerung ist auch dann unzulässig, wenn die Rechtzeitigkeit des Antrags offen ist. -/
theorem verlaengerung_zu_lang_nein :
    verlaengerungZulaessig ⟨2033, 12, 31⟩ ⟨2034, 1, 2⟩ ⟨2045, 12, 31⟩ = .nein := by
  decide +kernel

/-- Beispiel: Eine rechtzeitig beantragte Verlängerung ab dem 1. 1. 2032 bis 31. 12. 2036 ist zulässig; bis 31. 12. 2037 nicht. -/
theorem verlaengerung_fuenf_jahre :
    verlaengerungZulaessig ⟨2031, 12, 31⟩ ⟨2031, 12, 1⟩ ⟨2036, 12, 31⟩ = .ja ∧
    verlaengerungZulaessig ⟨2031, 12, 31⟩ ⟨2031, 12, 1⟩ ⟨2037, 12, 31⟩ = .nein := by
  decide +kernel

/-- Beispiel: Eine verspätete Verlängerung ist nicht zulässig, auch wenn die neue Dauer fünf Jahre nicht übersteigt. -/
theorem verlaengerung_verspaetet_nein :
    verlaengerungZulaessig ⟨2031, 12, 31⟩ ⟨2032, 1, 2⟩ ⟨2036, 12, 31⟩ = .nein := by
  decide +kernel

/-- Beispiel Frühjahr 2020: Ablauf 31. 3. 2020, Antrag am 15. 4. 2020: nicht sicher verspätet. -/
theorem verlaengerung_fruehjahr2020_offen : verlaengerungAntragRechtzeitig ⟨2020, 3, 31⟩ ⟨2020, 4, 15⟩ = .offen := by
  decide +kernel

end AustrianLawLean.SlbgBauprodG.Zulassung
