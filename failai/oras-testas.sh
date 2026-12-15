#!/usr/bin/env bash

PAVYKO=0
KLAIDA=0

# -5 °C – žemiau nulio
GAUTA=$(./oras.sh -5)
if [[ "$GAUTA" == "Šalta" ]]; then
  echo "✅ -5: $GAUTA"
  PAVYKO=$((PAVYKO + 1))
else
  echo "❌ -5: laukta Šalta, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

# 0 °C – riba
<<<<<<< HEAD
GAUTA=$(./oras.sh 15)
=======
GAUTA=$(./oras.sh 1)
>>>>>>> upstream/main
if [[ "$GAUTA" == "Vėsu" ]]; then
  echo "✅ 15: $GAUTA"
  PAVYKO=$((PAVYKO + 1))
else
  echo "❌ 15: laukta Vėsu, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

# 20 °C – šilta
GAUTA=$(./oras.sh 20)
if [[ "$GAUTA" == "Šilta" ]]; then
  echo "✅ 20: $GAUTA"
  PAVYKO=$((PAVYKO + 1))
else
  echo "❌ 20: laukta Šilta, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

<<<<<<< HEAD
=======
GAUTA=$(./oras.sh 15)
if [[ "$GAUTA" == "Vėsu" ]]; then
 echo "✅ 15: $GAUTA"
 ((PAVYKO++))
else
 echo "❌ 20: laukta Vėsu, gauta $GAUTA"
 ((KLAIDA++))
fi
>>>>>>> upstream/main

echo "Pavyko: $PAVYKO iš $((PAVYKO + KLAIDA))"
[[ $KLAIDA -eq 0 ]]
