import AustrianLawLean.ABGB.Adoption
import AustrianLawLean.BVG.Kinderrechte

/-!
# Praxisfall 26: Mindestaltersabstand von sechzehn Jahren bei der Adoption (§ 193 Abs 2 ABGB, Art 1 und 7 BVG über die Rechte von Kindern)

Der VfGH hebt auf Antrag des OGH die Wortfolge „mindestens sechzehn Jahre“ in § 193 Abs 2 ABGB idF BGBl. I Nr. 15/2013 als verfassungswidrig auf, weil die ausnahmslose Anordnung eines Altersabstands von sechzehn Jahren zwischen Wahleltern und Wahlkind das Kindeswohl unverhältnismäßig beeinträchtigt. Die Aufhebung tritt mit Ablauf des 31. Dezember 2015 in Kraft.
Heute verlangt das Gesetz nur noch, dass die Wahleltern „älter als das Wahlkind“ sind (`ABGB.Adoption`).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH G18/2014, 11. 12. 2014 (VfSlg 19941)
* **ECLI:** ECLI:AT:VFGH:2014:G18.2014
* **RIS-Dokumentnummer:** JFT_20141211_14G00018_00 (Rechtssatz: JFR_20141211_14G00018_01)
* **Angewandter Rechtssatz (RIS):** „Das Kindeswohl genießt - ebenso wie der Anspruch auf bestmögliche Entwicklung und Entfaltung - nicht absoluten Vorrang, sondern steht unter dem Vorbehalt von nach Art7 BVG über die Rechte von Kindern zulässigen Beschränkungen. Eine gesetzliche Regelung, die zu Maßnahmen ermächtigt, welche die Entwicklung und Entfaltung und mithin das Kindeswohl beeinträchtigen können, muss zur Erreichung der in Art7 genannten Ziele notwendig sein, mithin einem dieser Ziele dienen und verhältnismäßig sein.“
* **Spruch (RIS-Volltext):** „In §193 Abs2 ABGB, JGS Nr 946/1811, idF BGBl I Nr 15/2013, wird die Wortfolge "mindestens sechzehn Jahre" als verfassungswidrig aufgehoben. II. Die Aufhebung tritt mit Ablauf des 31. Dezember 2015 in Kraft. III. Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft.“
* **Tragende Stelle (RIS-Volltext, Begründung 4.3, 4.4 und 4.7):** „Diese Regelung dient einem legitimen Ziel iSd Art7 BVG über die Rechte von Kindern.“ Weiter: „Eine ausnahmslose und generelle Anordnung des Altersabstands kann jedoch – wie der dem Antrag des Obersten Gerichtshofes zugrunde liegende Fall zeigt – das Kindeswohl in unverhältnismäßiger Weise beeinträchtigen“. Und: „[…] gelangt der Verfassungsgerichtshof zum Ergebnis, dass letztere die Schwere des Eingriffs nicht aufzuwiegen vermögen, der Eingriff mithin unverhältnismäßig ist.“ (4.7; Punkt 5 der Begründung: „verstößt daher gegen Art1 BVG über die Rechte von Kindern“.)

## Sachverhalt

Nach den Feststellungen im Antrag des OGH (Begründung II): Das Wahlkind wurde am 22. Juni 1997 geboren. Der leibliche Vater (geboren am 18. Februar 1976) ist seit 1999 allein mit der Obsorge betraut; die leibliche Mutter wurde am 7. Oktober 1981 geboren, zu ihr gab es seit 1998 keinen Kontakt mehr. Seit dem 30. Juni 2012 ist der Vater mit der Wahlmutter (geboren am 11. November 1981) verheiratet.
Am 15. Juli 2013 schlossen der Vater, als gesetzlicher Vertreter, und die Wahlmutter einen Vertrag über die Annahme an Kindes statt, und der Vater beantragte für sein Kind die Bewilligung der Adoption. Die Wahlmutter hat das 25. Lebensjahr vollendet, ist aber nur fünfzehn Jahre, sieben Monate und elf Tage älter als das Kind. Das Erstgericht wies den Antrag ohne Prüfung des Vorbringens ab, weil die Wahlmutter nicht sechzehn Jahre älter sei; das Rekursgericht bestätigte.
Der OGH stellte im Revisionsrekursverfahren den Antrag auf Aufhebung der Wortfolge „mindestens sechzehn Jahre“, hilfsweise des § 193 Abs 2 ABGB zur Gänze.

## Wertungen des Gerichts

* **Legitimes Ziel (Wertung des VfGH):** Die starre Altersabstandsgrenze dient nach 4.3 der öffentlichen Ordnung und dem Schutz der Rechte anderer im Sinn des Art 7 BVG (Rechtssicherheit, Handhabbarkeit, Kindeswohl an sich). Das Modell übersetzt das als Zielverfolgung `ja` und setzt das Ziel `oeffentlicheRuheUndOrdnung` (**Übersetzung**; der VfGH nennt „öffentliche Ordnung“ und „Schutz der Rechte anderer“).
* **Unverhältnismäßigkeit (Wertung des VfGH):** Die Nachteile der starren Grenze überwiegen. Das Modell übersetzt das als `verhaeltnismaessig := nein` (**Übersetzung**: Der VfGH prüft das Gesetz, nicht den einzelnen Antrag). Das Ergebnis ist von der Wahl des Ziels unabhängig (`unabhaengig_vom_ziel`).
* **Gesetzliche Grundlage:** § 193 Abs 2 ABGB idF BGBl. I Nr. 15/2013 ist ein Gesetz; Grundlage `ja`.
* **Wirkung der Aufhebung (Spruch II und III):** Die Aufhebung tritt mit Ablauf des 31. Dezember 2015 in Kraft; frühere Bestimmungen treten nicht wieder in Kraft. **Grenze der Rechenregel:** Für den Anlassfall (den Antrag des Vaters) gilt Art 140 Abs 7 und 8 B-VG; wie das Anlassverfahren ausging, ist nicht nachgerechnet.

## Ergebnis

Spruch: Aufhebung der Wortfolge „mindestens sechzehn Jahre“ in § 193 Abs 2 ABGB mit Ablauf des 31. Dezember 2015. Modell: Die Wahlmutter ist nach dem damaligen Wortlaut nicht sechzehn Jahre älter (`nicht_sechzehn_aelter`), nach dem heutigen Wortlaut aber älter als das Wahlkind (`ABGB.Adoption.Annehmender.aelterAls`); die Eingriffsprüfung nach Art 1 und 7 BVG ergibt mit der Wertung des VfGH `verletzt` (`unverhaeltnismaessig`), mit offener Wertung `offen`.

## Verwendete Module

* `AustrianLawLean.ABGB.Adoption`: `Annehmender`, `Annehmender.aelterAls`, `Annehmender.mindestalter`
* `AustrianLawLean.BVG.Kinderrechte`: `Massnahme`, `Massnahme.pruefe`, `art7`
* `AustrianLawLean.Grundlagen.Datum`: `plusJahre`, `le`, `toTag`

## Nicht nachgerechnet

* Die Bedenken des OGH zu Art 8, Art 12 und Art 14 EMRK und zu Art 7 B-VG (der VfGH ging darauf nicht ein), die Zulässigkeit des Antrags (zu enge Fassung, Präjudizialität), die Äußerung der Bundesregierung im Einzelnen, die vorangehende Rechtslage nach § 180 ABGB (achtzehn Jahre mit geringfügiger Unterschreitung) und die Rechtsprechung des EGMR.
* Das Schicksal des Anlassverfahrens und der Adoption selbst; die Bewilligung (§ 194 ABGB: Kindeswohl, dem Eltern-Kind-Verhältnis entsprechende Beziehung) ist nicht geprüft, nur der Altersabstand.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.AdoptionAltersabstand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EMRK.Eingriff (Ziel)

/-- Geburtstag des Wahlkindes. -/
def wahlkind : Datum := ⟨1997, 6, 22⟩

/-- Die Wahlmutter. -/
def wahlmutter : ABGB.Adoption.Annehmender := { geburt := ⟨1981, 11, 11⟩ }

/-- Tag des Adoptionsvertrags. -/
def vertrag : Datum := ⟨2013, 7, 15⟩

/-- Tag der Entscheidung des VfGH. -/
def entscheidungVfGH : Datum := ⟨2014, 12, 11⟩

/-- Zahlen der Entscheidung: 514 Tage vom Vertrag bis zur Entscheidung des VfGH, 385 Tage von der Entscheidung bis zum Ablauf des 31. Dezember 2015. -/
theorem zahlen_der_entscheidung :
    entscheidungVfGH.toTag - vertrag.toTag = 514 ∧ (⟨2015, 12, 31⟩ : Datum).toTag - entscheidungVfGH.toTag = 385 := by
  decide

/-- Die Wahlmutter hat das 25. Lebensjahr vollendet, ist älter als das Kind und über 15, aber nicht sechzehn Jahre älter (15 Jahre, 7 Monate, 11 Tage). -/
theorem nicht_sechzehn_aelter :
    wahlmutter.mindestalter vertrag = true ∧ wahlmutter.aelterAls wahlkind = true ∧
    Datum.le (Datum.plusJahre wahlmutter.geburt 15) wahlkind = true ∧
    Datum.le (Datum.plusJahre wahlmutter.geburt 16) wahlkind = false := by
  decide

/-- **Frage:** War die Adoption nach dem damaligen Wortlaut (sechzehn Jahre Abstand) möglich, und wäre sie es nach dem heutigen Wortlaut? **Antwort:** Nein nach dem damaligen Wortlaut: Der Abstand betrug weniger als sechzehn Jahre. Nach dem heutigen Wortlaut („älter als das Wahlkind“) fehlt dieses Hindernis. -/
theorem damals_und_heute :
    Datum.le (Datum.plusJahre wahlmutter.geburt 16) wahlkind = false ∧ wahlmutter.aelterAls wahlkind = true := by
  decide

/-- Die Maßnahme (das Gesetz) nach der Wertung des VfGH: Kind betroffen, das Kindeswohl beeinträchtigt, gesetzliche Grundlage und Zielverfolgung `ja`, Verhältnismäßigkeit `nein`. -/
def gesetz (z : Ziel) : BVG.Kinderrechte.Massnahme :=
  { kindBetroffen := .ja, beeintraechtigt := true, gesetzlicheGrundlage := .ja, ziel := some z, zielVerfolgt := .ja, verhaeltnismaessig := .nein }

/-- **Frage:** Verstößt die starre Altersgrenze nach Art 1 und 7 BVG über die Rechte von Kindern, und ist das vom gewählten Ziel abhängig? **Antwort:** Ja, mit der Wertung des VfGH (`unverhaeltnismaessig`), gleich welches Ziel des Art 7 man ansetzt; wäre die Verhältnismäßigkeit offen, bliebe das Ergebnis `offen`, und mit Verhältnismäßigkeit `ja` wäre sie gerechtfertigt. -/
theorem unabhaengig_vom_ziel :
    (∀ z ∈ BVG.Kinderrechte.art7.ziele, (gesetz z).pruefe = .verletzt .unverhaeltnismaessig) ∧
    (gesetz .oeffentlicheRuheUndOrdnung).pruefe = .verletzt .unverhaeltnismaessig ∧
    ({ gesetz .oeffentlicheRuheUndOrdnung with verhaeltnismaessig := .offen } : BVG.Kinderrechte.Massnahme).pruefe = .offen .verhaeltnismaessigkeit ∧
    ({ gesetz .oeffentlicheRuheUndOrdnung with verhaeltnismaessig := .ja } : BVG.Kinderrechte.Massnahme).pruefe = .gerechtfertigt := by
  decide

end AustrianLawLean.Praxisfaelle.AdoptionAltersabstand
