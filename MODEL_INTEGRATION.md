# Model integration

The product exports three independent service interfaces: `ClassicalInferenceService`, `PureQuantumInferenceService` and `HybridQuantumInferenceService`. All return structured status and errors; unavailable models never receive placeholder predictions.

Classical Logistic Regression, LinearSVC and Random Forest were preserved without retraining. Random Forest is the default based on saved-model verified evaluation. The original missing scaler was recovered from original raw data and checked against every supplied selected row. The deployed input uses 20 exact ordered features; no PCA is present. Source class 8 (Heartbleed) is absent from all supplied fitted models. Original multiclass labels remain visible beside the documented BENIGN/ATTACK mapping.

The final hybrid source uses median imputation, its own fitted ExtraTrees attack probability, angle `2 asin(sqrt(p))`, and one-qubit QSVC/VQC/EstimatorQNN heads. It does not accept the classical engine's prediction. A necessary, explicit export reproduction recovered missing fitted state and verified all 670 saved held-out predictions per head. Runtime inference does not retrain. The verified upstream scaling bridge accepts the canonical raw representation independently.

Pure Quantum outputs are preserved for browsing, with detailed missing-source blockers. Reported five-qubit resources and plotted states are historical claims; they cannot supply a runnable model, exact encoding, trained weights or a trustworthy raw-flow mapping.

Use `/api/v1/pipelines` for exact current contracts and `/api/v1/analysis/sample` for a preserved source-derived controlled sample. `raw` and `selected_scaled` inputs are distinct. Missing, extra, reordered and invalid numeric fields are rejected; no imputation substitutes for missing contract fields. Actual model preprocessing is applied only after the contract passes.

Saved-model probabilities are identified as probabilities, without calibration claims. LinearSVC margins remain decision scores. Rule-based risk is a triage index. Accuracy requires verified ground truth; agreement is not accuracy. Global feature importance and coefficients are shown only with their methodological limits.

See [integration_contract.md](docs/integration_contract.md) and each pipeline audit for exact feature order, hashes, labels, training parameters, conflicting historical metrics and source evaluation limitations.
